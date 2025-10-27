// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

// TODO: 导入 ERC721, ERC721URIStorage, ERC721Enumerable, Ownable, Counters, ReentrancyGuard 等合约

/**
 * @title MyNFT
 * @dev ERC721 NFT合约 TODO: 支持铸造、元数据存储和枚举功能
 */
contract MyNFT /* TODO: 继承 ERC721, ERC721URIStorage, ERC721Enumerable, Ownable, ReentrancyGuard */ {
    using Counters for Counters.Counter;

    // TODO: 声明代币ID计数器 _tokenIdCounter
    // TODO: 声明铸造费用 mintPrice
    // TODO: 声明最大供应量 maxSupply
    // TODO: 声明每个地址最大铸造数量 maxMintPerAddress
    // TODO: 声明铸造状态 mintingEnabled
    // TODO: 声明每个地址已铸造数量 mapping mintedCount
    // TODO: 声明版税接收者 royaltyReceiver 和版税百分比 royaltyPercentage

    // TODO: 声明事件 NFTMinted(address to, uint256 tokenId, string tokenURI)
    // TODO: 声明事件 MintPriceUpdated(uint256 oldPrice, uint256 newPrice)
    // TODO: 声明事件 MintingStatusChanged(bool enabled)
    // TODO: 声明事件 RoyaltyUpdated(address receiver, uint256 percentage)

    constructor(
        string memory name,
        string memory symbol,
        address _royaltyReceiver
    ) /* TODO: 调用 ERC721 构造函数并初始化 royaltyReceiver 和 _tokenIdCounter */ {}

    /**
     * @dev 铸造NFT
     * @param to 接收者地址
     * @param tokenURI 代币元数据URI
     */
    function mint(address to, string memory tokenURI) public payable /* TODO: 添加 nonReentrant */ {
        // TODO: 检查 mintingEnabled
        // TODO: 检查 to 是否为零地址
        // TODO: 检查 tokenURI 是否为空
        // TODO: 检查总供应量是否超过 maxSupply
        // TODO: 检查每个地址已铸造数量是否超过 maxMintPerAddress
        // TODO: 如果 msg.sender 不是 owner，则检查支付金额是否 >= mintPrice
        // TODO: 获取当前 tokenId
        // TODO: 自增 _tokenIdCounter
        // TODO: 调用 _safeMint 铸造 NFT
        // TODO: 设置 tokenURI
        // TODO: 更新 mintedCount
        // TODO: 触发 NFTMinted 事件
        // TODO: 如果支付金额大于 mintPrice，则退还多余ETH
    }

    /**
     * @dev 批量铸造NFT（仅限合约所有者）
     * @param to 接收者地址
     * @param tokenURIs 代币元数据URI数组
     */
    function batchMint(address to, string[] memory tokenURIs) external /* TODO: 添加 onlyOwner */ {
        // TODO: 检查 to 是否为零地址
        // TODO: 检查 tokenURIs 是否为空数组
        // TODO: 检查总供应量是否超过 maxSupply
        // TODO: 遍历 tokenURIs
        //    TODO: 检查每个 tokenURI 是否为空
        //    TODO: 获取当前 tokenId 并自增
        //    TODO: 铸造 NFT 并设置 tokenURI
        //    TODO: 触发 NFTMinted 事件
        // TODO: 更新 mintedCount
    }

    /**
     * @dev 设置铸造价格（仅限合约所有者）
     */
    function setMintPrice(uint256 _mintPrice) external /* TODO: 添加 onlyOwner */ {
        // TODO: 保存旧价格
        // TODO: 更新 mintPrice
        // TODO: 触发 MintPriceUpdated 事件
    }

    /**
     * @dev 设置铸造状态（仅限合约所有者）
     */
    function setMintingEnabled(bool _enabled) external /* TODO: 添加 onlyOwner */ {
        // TODO: 更新 mintingEnabled
        // TODO: 触发 MintingStatusChanged 事件
    }

    /**
     * @dev 设置最大供应量（仅限合约所有者）
     */
    function setMaxSupply(uint256 _maxSupply) external /* TODO: 添加 onlyOwner */ {
        // TODO: 检查 _maxSupply 是否 >= 当前代币数量
        // TODO: 更新 maxSupply
    }

    /**
     * @dev 设置每个地址最大铸造数量（仅限合约所有者）
     */
    function setMaxMintPerAddress(uint256 _maxMintPerAddress) external /* TODO: 添加 onlyOwner */ {
        // TODO: 更新 maxMintPerAddress
    }

    /**
     * @dev 设置版税信息（仅限合约所有者）
     */
    function setRoyalty(address _receiver, uint256 _percentage) external /* TODO: 添加 onlyOwner */ {
        // TODO: 检查 _receiver 是否为零地址
        // TODO: 检查 _percentage 是否超过上限
        // TODO: 更新 royaltyReceiver 和 royaltyPercentage
        // TODO: 触发 RoyaltyUpdated 事件
    }

    /**
     * @dev 获取当前代币ID
     */
    function getCurrentTokenId() external view returns (uint256) {
        // TODO: 返回 _tokenIdCounter 当前值
    }

    /**
     * @dev 获取总供应量
     */
    function totalSupply() public view override returns (uint256) {
        // TODO: 返回总供应量
    }

    /**
     * @dev 获取用户拥有的所有代币ID
     */
    function tokensOfOwner(address owner) external view returns (uint256[] memory) {
        // TODO: 获取用户 token 数量
        // TODO: 如果为0，返回空数组
        // TODO: 遍历用户的 token 索引，填充 tokenIds 数组
        // TODO: 返回 tokenIds
    }

    /**
     * @dev 检查代币是否存在
     */
    function exists(uint256 tokenId) external view returns (bool) {
        // TODO: 调用 _exists(tokenId) 返回布尔值
    }

    /**
     * @dev 支持 EIP-2981 版税标准
     */
    function royaltyInfo(uint256 tokenId, uint256 salePrice) external view returns (address receiver, uint256 royaltyAmount) {
        // TODO: 检查 token 是否存在
        // TODO: 返回 royaltyReceiver
        // TODO: 计算 royaltyAmount = salePrice * royaltyPercentage / 10000
    }

    /**
     * @dev 提取合约余额（仅限合约所有者）
     */
    function withdraw() external /* TODO: 添加 onlyOwner */ {
        // TODO: 获取合约余额
        // TODO: 检查余额是否大于0
        // TODO: 提取合约余额到 owner
    }

    /**
     * @dev 紧急提取指定 ERC20 代币（仅限合约所有者）
     */
    function emergencyWithdrawToken(address token) external /* TODO: 添加 onlyOwner */ {
        // TODO: 检查 token 地址是否为零
        // TODO: 获取合约 token 余额
        // TODO: 检查余额是否大于0
        // TODO: 调用 transfer 转账到 owner
    }

    // TODO: 重写 _beforeTokenTransfer, _burn, tokenURI, supportsInterface 等函数以解决继承冲突

    // TODO: 接收ETH的 receive 函数
    // TODO: fallback 函数
}

// TODO: 声明 IERC20 接口（balanceOf 和 transfer）
