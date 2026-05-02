import numpy as np
import matplotlib.pyplot as plt
import gzip

# 数据加载函数
def load_images(filename):
    with gzip.open(filename, 'rb') as f:
        magic_number = int.from_bytes(f.read(4), byteorder='big')
        num_images = int.from_bytes(f.read(4), byteorder='big')
        num_rows = int.from_bytes(f.read(4), byteorder='big')
        num_cols = int.from_bytes(f.read(4), byteorder='big')
        images = np.frombuffer(f.read(), dtype=np.uint8).reshape(num_images, num_rows, num_cols)
    return images

def load_labels(filename):
    with gzip.open(filename, 'rb') as f:
        magic_number = int.from_bytes(f.read(4), byteorder='big')
        num_labels = int.from_bytes(f.read(4), byteorder='big')
        labels = np.frombuffer(f.read(), dtype=np.uint8)
    return labels

# 1. 加载数据
train_images_file = r'd:\Users\12963\trae\MNIST\raw\train-images-idx3-ubyte.gz'
train_labels_file = r'd:\Users\12963\trae\MNIST\raw\train-labels-idx1-ubyte.gz'
train_images = load_images(train_images_file)
train_labels = load_labels(train_labels_file)

print(train_images.shape)   # (60000, 28, 28)
print(train_labels.shape)   # (60000,)

# 使用数据子集进行SVD分解，减少计算量
n_samples = 10000  # 使用前10000个样本
train_images_subset = train_images[:n_samples]
train_labels_subset = train_labels[:n_samples]
print(f"使用前{n_samples}个样本进行SVD分解")

# 2. 展平为向量
X = train_images_subset.reshape(n_samples, -1)   # (n_samples, 784)

# 3. 数据标准化（很重要！）
X = X / 255.0

# 4. 中心化
X_mean = np.mean(X, axis=0)
X_centered = X - X_mean

# 5. SVD分解
U, S, Vt = np.linalg.svd(X_centered, full_matrices=False)

print("奇异值数量:", len(S))

plt.figure()
plt.plot(S)
plt.yscale('log')
plt.title('Singular Value Decay')
plt.xlabel('Index')
plt.ylabel('Singular Value (log scale)')
plt.show()

# 选择一个样本
img = X_centered[0]

# 不同k值重构
k_values = [10, 50, 100]

plt.figure(figsize=(10,4))

for i, k in enumerate(k_values):
    Vk = Vt[:k, :]
    Uk = U[0, :k]
    
    recon = Uk @ np.diag(S[:k]) @ Vk
    recon = recon + X_mean
    
    plt.subplot(1,3,i+1)
    plt.imshow(recon.reshape(28,28), cmap='gray')
    plt.title(f'k={k}')
    plt.axis('off')

plt.show()

# 计算不同k值的重构误差
reconstruction_errors = []
for k in k_values:
    # 计算前k个主成分的重构
    Vk = Vt[:k, :]
    Uk = U[:, :k]
    S_k = np.diag(S[:k])
    
    # 重构数据
    X_reconstructed = (Uk @ S_k @ Vk) + X_mean
    
    # 计算重构误差（均方误差）
    error = np.mean(np.square(X - X_reconstructed))
    reconstruction_errors.append(error)
    print(f'k={k}时的重构误差: {error:.6f}')

# 计算解释方差比例
explained_variance = S**2 / np.sum(S**2)
explained_variance_ratio = np.cumsum(explained_variance)

# 绘制解释方差比例曲线
plt.figure()
plt.plot(range(1, len(explained_variance_ratio) + 1), explained_variance_ratio, marker='o')
plt.title('Cumulative Explained Variance vs. Number of Principal Components')
plt.xlabel('Number of Principal Components')
plt.ylabel('Cumulative Explained Variance')
plt.grid(True)
plt.show()

# 找到能够解释90%方差的主成分数
k_90 = np.argmax(explained_variance_ratio >= 0.9) + 1
print(f"解释90%方差所需的主成分数: {k_90}")

# 绘制重构误差曲线
plt.figure()
plt.plot(k_values, reconstruction_errors, marker='o')
plt.title('Reconstruction Error vs. Number of Principal Components')
plt.xlabel('Number of Principal Components (k)')
plt.ylabel('Mean Squared Error')
plt.grid(True)
plt.show()

# 可视化降维结果（前两个主成分）
print("\n可视化前两个主成分...")

# 选择前1000个样本进行可视化，避免点太多
n_vis_samples = 1000
X_projected = U[:n_vis_samples, :2] @ np.diag(S[:2])
labels_vis = train_labels_subset[:n_vis_samples]

plt.figure(figsize=(10, 8))
# 使用不同颜色区分不同的数字
scatter = plt.scatter(X_projected[:, 0], X_projected[:, 1], c=labels_vis, cmap='tab10', s=10, alpha=0.5)
plt.colorbar(scatter, ticks=range(10), label='Digit')
plt.title('MNIST Data Projection onto First Two Principal Components')
plt.xlabel('First Principal Component')
plt.ylabel('Second Principal Component')
plt.grid(True)
plt.show()

# 可选：只使用两种颜色区分奇数和偶数
print("\n可视化前两个主成分（奇数/偶数区分）...")
# 将标签转换为奇偶性（0表示偶数，1表示奇数）
parity = labels_vis % 2

plt.figure(figsize=(10, 8))
# 使用两种颜色区分奇数和偶数
scatter = plt.scatter(X_projected[:, 0], X_projected[:, 1], c=parity, cmap='coolwarm', s=10, alpha=0.5)
plt.colorbar(scatter, ticks=[0, 1], label='Parity (0=Even, 1=Odd)')
plt.title('MNIST Data Projection onto First Two Principal Components (Even/Odd)')
plt.xlabel('First Principal Component')
plt.ylabel('Second Principal Component')
plt.grid(True)
plt.show()