// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import "@openzeppelin/contracts/token/ERC721/IERC721Receiver.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Counters.sol";
import "@openzeppelin/contracts/security/Pausable.sol";

/**
 * @title NFTMarket
 * @dev NFT市场合约，支持上架、购买、拍卖等功能
 */
contract NFTMarket is IERC721Receiver, ReentrancyGuard, Ownable, Pausable {
    using Counters for Counters.Counter;
    
    Counters.Counter private _listingIdCounter;
    uint256 public platformFeePercentage = 250; // 2.5%
    address public feeRecipient;
    uint256 public minimumPrice = 0.001 ether;
    
    struct Listing {
        uint256 listingId;
        address nftContract;
        uint256 tokenId;
        address seller;
        uint256 price;
        bool active;
        uint256 createdAt;
        uint256 updatedAt;
    }
    
    struct Auction {
        uint256 auctionId;
        address nftContract;
        uint256 tokenId;
        address seller;
        uint256 startingPrice;
        uint256 currentBid;
        address currentBidder;
        uint256 endTime;
        bool active;
        uint256 createdAt;
    }
    
    struct Offer {
        uint256 offerId;
        address nftContract;
        uint256 tokenId;
        address buyer;
        uint256 price;
        uint256 expiration;
        bool active;
        uint256 createdAt;
    }
    
    mapping(uint256 => Listing) public listings;
    mapping(address => mapping(uint256 => uint256)) public nftToListingId;
    mapping(uint256 => Auction) public auctions;
    mapping(address => mapping(uint256 => uint256)) public nftToAuctionId;
    mapping(uint256 => Offer) public offers;
    mapping(address => mapping(uint256 => uint256[])) public nftToOfferIds;
    
    mapping(address => uint256[]) public userListings;
    mapping(address => uint256[]) public userAuctions;
    mapping(address => uint256[]) public userOffers;
    
    Counters.Counter private _auctionIdCounter;
    Counters.Counter private _offerIdCounter;
    
    event NFTListed(uint256 indexed listingId, address indexed nftContract, uint256 indexed tokenId, address seller, uint256 price);
    event NFTSold(uint256 indexed listingId, address indexed nftContract, uint256 indexed tokenId, address seller, address buyer, uint256 price);
    event ListingCancelled(uint256 indexed listingId, address indexed nftContract, uint256 indexed tokenId, address seller);
    event ListingPriceUpdated(uint256 indexed listingId, uint256 oldPrice, uint256 newPrice);
    event AuctionCreated(uint256 indexed auctionId, address indexed nftContract, uint256 indexed tokenId, address seller, uint256 startingPrice, uint256 endTime);
    event BidPlaced(uint256 indexed auctionId, address indexed bidder, uint256 bidAmount);
    event AuctionEnded(uint256 indexed auctionId, address indexed winner, uint256 winningBid);
    event OfferMade(uint256 indexed offerId, address indexed nftContract, uint256 indexed tokenId, address buyer, uint256 price, uint256 expiration);
    event OfferAccepted(uint256 indexed offerId, address indexed nftContract, uint256 indexed tokenId, address seller, address buyer, uint256 price);
    event PlatformFeeUpdated(uint256 oldFee, uint256 newFee);
    
    constructor(address _feeRecipient) {
        // TODO(1): 检查 `_feeRecipient` 不为零地址
        // TODO(2): 设置 feeRecipient 为 `_feeRecipient`
        // TODO(3): 初始化 listing / auction / offer ID，从1开始计数（increment）
    }

    function listNFT(address nftContract, uint256 tokenId, uint256 price) external nonReentrant whenNotPaused {
        // TODO(4): 校验 nftContract 非零
        // TODO(5): 校验 price >= minimumPrice
        // TODO(6): 校验该NFT未上架 (nftToListingId[nftContract][tokenId] == 0)
        // TODO(7): 校验 msg.sender 是 NFT 拥有者
        // TODO(8): 校验合约被授权转移该NFT
        // TODO(9): 生成新的 listingId 并自增
        // TODO(10): 创建 Listing 结构体并存储到 mappings 中
        // TODO(11): 更新 nftToListingId 与 userListings
        // TODO(12): 触发 NFTListed 事件
    }

    function buyNFT(uint256 listingId) external payable nonReentrant whenNotPaused {
        // TODO(13): 获取 listing 并校验其 active
        // TODO(14): 校验 msg.value >= listing.price 且 buyer != seller
        // TODO(15): 校验 NFT 仍属于卖家
        // TODO(16): 标记 listing 为 inactive 并清空 nftToListingId
        // TODO(17): 计算平台费与卖家应得金额
        // TODO(18): 转移 NFT 从 seller 到 buyer
        // TODO(19): 转账平台费与卖家金额
        // TODO(20): 退还多余ETH (msg.value - price)
        // TODO(21): 触发 NFTSold 事件
    }

    function cancelListing(uint256 listingId) external nonReentrant {
        // TODO(22): 获取 listing 并校验 active
        // TODO(23): 校验调用者是卖家或合约所有者
        // TODO(24): 标记 listing 为 inactive 并清空映射
        // TODO(25): 触发 ListingCancelled 事件
    }

    function updateListingPrice(uint256 listingId, uint256 newPrice) external {
        // TODO(26): 获取 listing 并校验 active
        // TODO(27): 校验调用者是卖家
        // TODO(28): 校验 newPrice >= minimumPrice 且 != 原价
        // TODO(29): 更新价格与更新时间戳
        // TODO(30): 触发 ListingPriceUpdated 事件
    }

    function createAuction(address nftContract, uint256 tokenId, uint256 startingPrice, uint256 duration) external nonReentrant whenNotPaused {
        // TODO(31): 校验 nftContract 非零
        // TODO(32): 校验起拍价 >= minimumPrice
        // TODO(33): 校验持续时间在 1小时~30天之间
        // TODO(34): 校验该NFT未在拍卖中
        // TODO(35): 校验 msg.sender 是NFT拥有者且已授权
        // TODO(36): 生成 auctionId 并递增
        // TODO(37): 创建 Auction 结构体存储并更新映射
        // TODO(38): 更新用户拍卖列表
        // TODO(39): 触发 AuctionCreated 事件
    }

    function placeBid(uint256 auctionId) external payable nonReentrant whenNotPaused {
        // TODO(40): 获取 auction 并校验 active 且未结束
        // TODO(41): 校验 msg.sender != seller
        // TODO(42): 校验出价 >= 起拍价 且 > 当前最高出价
        // TODO(43): 若已有出价者，退还前一个出价
        // TODO(44): 更新当前最高出价与出价者
        // TODO(45): 若在最后5分钟出价，则延长5分钟
        // TODO(46): 触发 BidPlaced 事件
    }

    function endAuction(uint256 auctionId) external nonReentrant {
        // TODO(47): 获取 auction 并校验 active 且已结束
        // TODO(48): 标记为 inactive 并清空 nftToAuctionId
        // TODO(49): 如果存在出价者 -> 计算费用并转账+转NFT
        // TODO(50): 如果无人出价 -> 仅触发 AuctionEnded(0)
    }

    function makeOffer(address nftContract, uint256 tokenId, uint256 expiration) external payable nonReentrant whenNotPaused {
        // TODO(51): 校验 nftContract 非零
        // TODO(52): 校验报价金额 >= minimumPrice
        // TODO(53): 校验 expiration > 当前时间 且 <= 30天
        // TODO(54): 校验出价者不是NFT拥有者
        // TODO(55): 生成 offerId 并递增
        // TODO(56): 创建 Offer 并更新 mappings (offers, nftToOfferIds, userOffers)
        // TODO(57): 触发 OfferMade 事件
    }

    function acceptOffer(uint256 offerId) external nonReentrant {
        // TODO(58): 获取 offer 并校验 active 且未过期
        // TODO(59): 校验 msg.sender 是 NFT 拥有者且授权市场合约
        // TODO(60): 标记 offer 为 inactive
        // TODO(61): 计算平台费与卖家金额
        // TODO(62): 转移 NFT 与资金
        // TODO(63): 若 NFT 有活跃 listing，则取消之
        // TODO(64): 触发 OfferAccepted 事件
    }

    function cancelOffer(uint256 offerId) external nonReentrant {
        // TODO(65): 获取 offer 并校验 active
        // TODO(66): 校验 msg.sender == buyer
        // TODO(67): 标记为 inactive 并退还报价资金
    }

    function getActiveListings(uint256 offset, uint256 limit) external view returns (Listing[] memory) {
        // TODO(68): 获取总 listing 数
        // TODO(69): 计算分页范围 (offset, end)
        // TODO(70): 统计 active 数量
        // TODO(71): 创建动态数组并填充 active listing
        // TODO(72): 返回 activeListings
    }

    function getUserListings(address user) external view returns (Listing[] memory) {
        // TODO(73): 获取 user 的 listingIds
        // TODO(74): 根据 ID 构造 Listing 数组
        // TODO(75): 返回该用户所有上架记录
    }

    function setPlatformFee(uint256 _platformFeePercentage) external onlyOwner {
        // TODO(76): 校验 fee 不超过10% (<=1000)
        // TODO(77): 记录旧费率并更新新费率
        // TODO(78): 触发 PlatformFeeUpdated 事件
    }

    function setFeeRecipient(address _feeRecipient) external onlyOwner {
        // TODO(79): 校验 _feeRecipient 非零地址
        // TODO(80): 更新 feeRecipient
    }

    function setMinimumPrice(uint256 _minimumPrice) external onlyOwner {
        // TODO(81): 更新 minimumPrice
    }

    function pause() external onlyOwner {
        // TODO(82): 调用 _pause()
    }

    function unpause() external onlyOwner {
        // TODO(83): 调用 _unpause()
    }

    function emergencyWithdraw() external onlyOwner {
        // TODO(84): 获取合约余额并确保 >0
        // TODO(85): 将资金转移至 owner
    }

    function onERC721Received(address, address, uint256, bytes calldata) external pure override returns (bytes4) {
        // TODO(86): 返回 IERC721Receiver.onERC721Received.selector
    }

    receive() external payable {
        // TODO(87): 可接收ETH
    }

    fallback() external payable {
        // TODO(88): 处理回退接收ETH
    }
}
