> 🎯 **Rewarding green actions with blockchain-powered incentives**

A decentralized loyalty system that motivates sustainable behaviors by rewarding users with eco-tokens for environmentally friendly actions like biking, tree planting, and recycling.

## 🌟 Features

### 🏆 Gamified Levels
- **🌱 Green Beginner** (0-100 tokens)
- **🌿 Eco Enthusiast** (101-500 tokens)  
- **🛡️ Green Guardian** (501-1000 tokens)
- **🏅 Eco Champion** (1001-2500 tokens)
- **👑 Eco Master** (2501+ tokens)

### 🎬 Supported Green Actions
- 🚴 **Biking** - 25 tokens
- 🌳 **Tree Planting** - 50 tokens
- ♻️ **Recycling** - 15 tokens
- 🥤 **Refillable Container** - 20 tokens
- ☀️ **Solar Energy** - 40 tokens
- 💧 **Water Conservation** - 30 tokens
- 🗂️ **Composting** - 35 tokens

### 🤝 Business Partnerships
- Partner with eco-friendly businesses
- Redeem tokens for real-world rewards
- Track redemption analytics

### 🏃‍♂️ Community Challenges
- Time-limited group challenges
- Shared reward pools
- Community leaderboards

## 🚀 Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Stacks wallet for testing

### Installation

```bash
# Clone the project
git clone <repository-url>
cd Eco-Loyalty-Program-for-Sustainable-Behaviors

# Initialize contract
clarinet console
```

### 🔧 Contract Deployment

1. **Initialize the contract** (Owner only):
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors initialize-contract)
```

2. **Register as a user**:
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors register-user "your-username")
```

3. **Submit a green action**:
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors submit-green-action "biking" "proof-hash-123" "Biked 10km to work today")
```

4. **Check your profile**:
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-profile tx-sender)
```

## 📖 Usage Examples

### 👤 User Registration
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors register-user "EcoWarrior123")
```

### 🌍 Submit Green Action
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors 
  submit-green-action 
  "tree-planting" 
  "ipfs-hash-of-tree-photo" 
  "Planted 3 oak trees in Central Park")
```

### 🏪 Business Partner Registration (Owner only)
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors 
  register-business-partner 
  'SP1234567890 
  "Green Coffee Shop" 
  u50)
```

### 💰 Redeem Tokens
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors 
  redeem-tokens 
  u100 
  'SP1234567890)
```

### 🎯 Create Community Challenge (Owner only)
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors 
  create-community-challenge 
  "Plant 1000 Trees" 
  "Community goal to plant 1000 trees this month" 
  u5000 
  u4320)
```

### 🏃‍♀️ Join Challenge
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors join-challenge u1)
```

## 🔍 Read-Only Functions

### Check User Profile
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-profile 'SP1234567890)
```

### Check Token Balance
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-token-balance 'SP1234567890)
```

### View Action Details
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-action-details u1)
```

### Check Total Users
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-total-users)
```

## 🛡️ Security Features

- ✅ Owner-only functions for contract initialization
- ✅ User authentication and authorization checks
- ✅ Proof validation for green actions
- ✅ Balance verification for token redemption
- ✅ Time-based challenge validation
- ✅ Duplicate prevention mechanisms

## 🧪 Testing

```bash
# Run contract tests
clarinet test

# Check contract syntax
clarinet check
```

## 📋 Contract Architecture

### 🗄️ Data Structures
- **Users**: Profile data with levels and token balances
- **Green Actions**: Submitted eco-friendly activities with proofs
- **Business Partners**: Registered merchants for token redemption
- **Community Challenges**: Time-limited group activities
- **User Levels**: Gamification tiers with token thresholds

### 🔧 Core Functions
- User registration and profile management
- Green action submission and verification
- Token minting and burning
- Level progression system
- Business partnership management
- Community challenge creation and participation

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🌍 Environmental Impact

Every action tracked by this contract represents a real positive environmental impact. Together, we're building a more sustainable future! 🌱

---

Made with 💚 for the planet
