import numpy as np
import matplotlib.pyplot as plt
from matplotlib.image import imread

# 设置Matplotlib字体，确保中文显示正常
plt.rcParams['font.sans-serif'] = ['SimHei']  # 使用黑体
plt.rcParams['axes.unicode_minus'] = False  # 解决负号显示问题

# 1. 加载彩色图像
# 使用用户指定的本地图片
img_path = r"D:\Users\12963\trae\fig\CUBTB.jpg"
img = imread(img_path)
print(f"原始图像形状: {img.shape}")  # (height, width, channels)
print(f"图像数据类型: {img.dtype}")

# 显示原始图像
plt.figure(figsize=(10, 6))
plt.imshow(img)
plt.title('原始彩色图像')
plt.axis('off')
plt.show()

# 2. 数据预处理
# 将图像数据转换为浮点数并归一化
img_float = img.astype(float) / 255.0

# 3. 分离RGB通道
R = img_float[:, :, 0]
G = img_float[:, :, 1]
B = img_float[:, :, 2]

print(f"R通道形状: {R.shape}")
print(f"G通道形状: {G.shape}")
print(f"B通道形状: {B.shape}")

# 4. 对每个通道进行SVD分解
print("\n对每个通道进行SVD分解...")
U_r, S_r, Vt_r = np.linalg.svd(R, full_matrices=False)
U_g, S_g, Vt_g = np.linalg.svd(G, full_matrices=False)
U_b, S_b, Vt_b = np.linalg.svd(B, full_matrices=False)

print(f"R通道奇异值数量: {len(S_r)}")
print(f"G通道奇异值数量: {len(S_g)}")
print(f"B通道奇异值数量: {len(S_b)}")

# 绘制奇异值衰减曲线
plt.figure(figsize=(15, 5))

plt.subplot(131)
plt.plot(S_r)
plt.yscale('log')
plt.title('R通道奇异值衰减')
plt.xlabel('Index')
plt.ylabel('奇异值 (log scale)')

plt.subplot(132)
plt.plot(S_g)
plt.yscale('log')
plt.title('G通道奇异值衰减')
plt.xlabel('Index')
plt.ylabel('奇异值 (log scale)')

plt.subplot(133)
plt.plot(S_b)
plt.yscale('log')
plt.title('B通道奇异值衰减')
plt.xlabel('Index')
plt.ylabel('奇异值 (log scale)')

plt.tight_layout()
plt.show()

# 5. 不同k值的图像压缩
k_values = [10, 50, 100, 200]

plt.figure(figsize=(20, 5))

for i, k in enumerate(k_values):
    # 对每个通道进行压缩
    R_compressed = U_r[:, :k] @ np.diag(S_r[:k]) @ Vt_r[:k, :]
    G_compressed = U_g[:, :k] @ np.diag(S_g[:k]) @ Vt_g[:k, :]
    B_compressed = U_b[:, :k] @ np.diag(S_b[:k]) @ Vt_b[:k, :]
    
    # 裁剪值到[0, 1]范围
    R_compressed = np.clip(R_compressed, 0, 1)
    G_compressed = np.clip(G_compressed, 0, 1)
    B_compressed = np.clip(B_compressed, 0, 1)
    
    # 合并通道
    img_compressed = np.stack([R_compressed, G_compressed, B_compressed], axis=2)
    
    # 计算压缩率
    original_size = img.shape[0] * img.shape[1] * 3
    compressed_size = (k * img.shape[0] + k + k * img.shape[1]) * 3
    compression_ratio = original_size / compressed_size
    
    # 计算均方误差
    mse = np.mean((img_float - img_compressed) ** 2)
    
    plt.subplot(1, len(k_values), i + 1)
    plt.imshow(img_compressed)
    plt.title(f'k={k}\n压缩率: {compression_ratio:.2f}:1\nMSE: {mse:.4f}')
    plt.axis('off')

plt.tight_layout()
plt.show()

# 6. 计算不同k值的压缩误差
print("\n计算不同k值的压缩误差...")
compression_errors = []
compression_ratios = []

for k in k_values:
    # 对每个通道进行压缩
    R_compressed = U_r[:, :k] @ np.diag(S_r[:k]) @ Vt_r[:k, :]
    G_compressed = U_g[:, :k] @ np.diag(S_g[:k]) @ Vt_g[:k, :]
    B_compressed = U_b[:, :k] @ np.diag(S_b[:k]) @ Vt_b[:k, :]
    
    # 裁剪值到[0, 1]范围
    R_compressed = np.clip(R_compressed, 0, 1)
    G_compressed = np.clip(G_compressed, 0, 1)
    B_compressed = np.clip(B_compressed, 0, 1)
    
    # 合并通道
    img_compressed = np.stack([R_compressed, G_compressed, B_compressed], axis=2)
    
    # 计算均方误差
    mse = np.mean((img_float - img_compressed) ** 2)
    compression_errors.append(mse)
    
    # 计算压缩率
    original_size = img.shape[0] * img.shape[1] * 3
    compressed_size = (k * img.shape[0] + k + k * img.shape[1]) * 3
    compression_ratio = original_size / compressed_size
    compression_ratios.append(compression_ratio)
    
    print(f'k={k}: 压缩率={compression_ratio:.2f}:1, MSE={mse:.4f}')

# 绘制压缩误差曲线
plt.figure(figsize=(10, 6))
plt.plot(k_values, compression_errors, marker='o')
plt.title('压缩误差 vs 主成分数')
plt.xlabel('主成分数 (k)')
plt.ylabel('均方误差 (MSE)')
plt.grid(True)
plt.show()

# 绘制压缩率曲线
plt.figure(figsize=(10, 6))
plt.plot(k_values, compression_ratios, marker='o')
plt.title('压缩率 vs 主成分数')
plt.xlabel('主成分数 (k)')
plt.ylabel('压缩率')
plt.grid(True)
plt.show()

print("\n彩图压缩实验完成！")
print(f"原始图像大小: {img.shape[0]}x{img.shape[1]} 像素, {img.shape[2]} 通道")
print(f"原始数据量: {img.shape[0] * img.shape[1] * img.shape[2]} 像素值")
print(f"使用k={k_values[-1]}时的压缩数据量: {(k_values[-1] * img.shape[0] + k_values[-1] + k_values[-1] * img.shape[1]) * img.shape[2]} 元素")