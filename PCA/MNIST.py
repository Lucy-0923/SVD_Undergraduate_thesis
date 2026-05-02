import numpy as np
import matplotlib.pyplot as plt
from tensorflow.keras.datasets import mnist

# 1. 加载数据
(x_train, y_train), (x_test, y_test) = mnist.load_data()

print(x_train.shape)   # (60000, 28, 28)

# 2. 展平为向量
X = x_train.reshape(60000, -1)   # (60000, 784)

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