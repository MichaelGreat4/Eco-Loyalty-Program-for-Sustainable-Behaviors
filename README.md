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
- 🚴 **Biking** - 25 tokens, 12kg CO2 saved
- 🌳 **Tree Planting** - 50 tokens, 22kg CO2 saved
- ♻️ **Recycling** - 15 tokens, 7kg CO2 saved
- 🥤 **Refillable Container** - 20 tokens, 3kg CO2 saved
- ☀️ **Solar Energy** - 40 tokens, 18kg CO2 saved
- 💧 **Water Conservation** - 30 tokens, 9kg CO2 saved
- 🗂️ **Composting** - 35 tokens, 14kg CO2 saved

### 🌍 Carbon Impact Tracking
- **Real-time CO2 tracking** - Measure actual environmental impact
- **Carbon Milestones** - Unlock achievements at 100kg, 500kg, 1000kg saved
- **Global Impact** - View total carbon saved by all users
- **Scientific Accuracy** - Based on environmental research data

### 🤝 Business Partnerships
- Partner with eco-friendly businesses
- Redeem tokens for real-world rewards
- Track redemption analytics

### 🏃‍♂️ Community Challenges
- Time-limited group challenges
- Shared reward pools
- Community leaderboards

### 👥 User Referral System
- Generate unique referral codes to invite friends
- Earn 50 bonus tokens when referrals complete their first green action
- Track referral counts and build community networks

### 💸 Token Transfers
- Enable peer-to-peer eco-token exchanges between registered users
- Foster a dynamic community economy with trading and gifting capabilities
- Secure transfers with balance and user validation checks

### 🔒 Eco-Token Staking
- Stake eco-tokens to earn passive rewards based on amount and duration
- Claim staking rewards periodically to boost token holdings
- Unstake tokens anytime while maintaining earned rewards
- Promote long-term commitment to sustainable behaviors through economic incentives

### 🗳️ Community Governance for Action Proposals
- Enable users to propose new green actions with custom rewards and carbon impacts
- Community voting system to approve or reject proposals democratically
- Owner finalizes proposals based on voting results with minimum threshold
- Foster innovation and community-driven expansion of sustainable activities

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

### 👥 Generate Referral Code
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors generate-referral-code)
```

### 📝 Register with Referral Code
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  register-user
  "EcoWarrior2024"
  (some "REF123456"))
```
### 💸 Transfer Tokens
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  transfer-tokens
  u50
  'SP1234567890)
```

### 🔒 Stake Tokens
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  stake-tokens
  u100)
```

### 💰 Claim Staking Rewards
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  claim-staking-rewards)
```

### 🔓 Unstake Tokens
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  unstake-tokens
  u50)
```

### 🗳️ Propose New Action
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  propose-new-action
  "electric-vehicle"
  u30
  u15
  "Using electric vehicles for transportation")
```

### 🗳️ Vote on Proposal
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  vote-on-proposal
  u1
  true)
```

### 🗳️ Finalize Proposal (Owner only)
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors
  finalize-proposal
  u1)
```


## � Read-Only Functions

### Check User Profile
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-profile 'SP1234567890)
```

### Check Token Balance
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-token-balance 'SP1234567890)
```

### Check Carbon Savings
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-carbon-savings 'SP1234567890)
```

### View Global Carbon Impact
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-global-carbon-saved)
```

### Check Carbon Milestones
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-carbon-milestone u1)
```

### Check Staking Info
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-staking-info 'SP1234567890)
```

### View Action Details
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-action-details u1)
```

### Check Total Users
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-total-users)
```

### View Proposal Details
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-proposal-details u1)
```

### Check User Vote on Proposal
```clarity
(contract-call? .Eco-Loyalty-Program-for-Sustainable-Behaviors get-user-vote u1 'SP1234567890)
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
- **Staking Info**: Tracks staked amounts, staking times, and last claim times
- **Action Proposals**: Community-submitted proposals for new green actions
- **Proposal Votes**: Records user votes on proposals to ensure one-vote-per-user

### 🔧 Core Functions
- User registration and profile management
- Green action submission and verification
- Token minting, burning, and peer-to-peer transfers
- Level progression system
- Business partnership management
- Community challenge creation and participation
- Eco-token staking and reward claiming
- Action proposal submission and community voting
- Proposal finalization and integration into reward system
- Eco-token donation to community pool
- Owner-controlled withdrawal for verified environmental projects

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
