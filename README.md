# Consumer Behavior Simulator

A sophisticated, prompt-driven consumer simulation application that uses advanced NLP to interpret natural language prompts and simulate any market or consumer behavior scenario.

## Features

- **🎯 Prompt-Driven Simulation**: Describe any consumer behavior scenario in natural language
- **🧠 Advanced NLP Interpretation**: Automatically extracts context (audience, product, stimulus) from prompts
- **📊 Comprehensive Metrics**: 
  - Conversion rates
  - Engagement rates
  - Sentiment analysis (positive, neutral, negative)
- **📈 Rich Visualizations**: Interactive charts showing:
  - Conversion by age groups
  - Engagement by income levels
  - Sentiment distribution
  - Demographic breakdowns
- **🎨 Minimal, Elegant UI**: Clean design with large central prompt box
- **🌐 Universal Scenarios**: Not limited to products or prices - works for any consumer/market scenario

## Tech Stack

### Backend
- **FastAPI**: High-performance Python web framework
- **Advanced NLP**: Context extraction (audience, product, stimulus)
- **Probabilistic Simulation**: Realistic consumer behavior modeling

### Frontend
- **Next.js 14**: React framework with App Router
- **TypeScript**: Type-safe development
- **TailwindCSS**: Utility-first CSS framework
- **Recharts**: Beautiful, responsive charts
- **Axios**: HTTP client

## Project Structure

```
Consumer simulation app/
├── backend/
│   ├── main.py              # FastAPI with NLP and simulation engine
│   └── requirements.txt     # Python dependencies
├── frontend/
│   ├── app/
│   │   ├── page.tsx        # Main page with prompt box
│   │   ├── layout.tsx      # Root layout
│   │   └── globals.css     # Global styles
│   ├── components/
│   │   ├── PromptBox.tsx           # Large central prompt input
│   │   ├── MetricsDashboard.tsx    # Key metrics display
│   │   ├── ChartsSection.tsx       # Charts container
│   │   ├── ConversionChart.tsx     # Conversion visualizations
│   │   ├── EngagementChart.tsx     # Engagement visualizations
│   │   ├── SentimentChart.tsx      # Sentiment pie chart
│   │   └── DemographicBreakdown.tsx # Demographic analysis
│   ├── types/
│   │   └── index.ts        # TypeScript definitions
│   └── package.json
└── README.md
```

## Installation & Setup

### Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Create virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Run server:
```bash
python main.py
```

API available at `http://localhost:8000`

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Run development server:
```bash
npm run dev
```

App available at `http://localhost:3000`

## Usage

1. Start both backend and frontend servers
2. Open `http://localhost:3000` in your browser
3. Enter a natural language prompt describing your scenario
4. Click "Run Simulation"
5. View comprehensive metrics and visualizations

## Example Prompts

The system can interpret and simulate any consumer behavior scenario:

- **Marketing**: "How do millennials in urban areas respond to social media campaigns for new smartphones?"
- **Pricing**: "Simulate consumer behavior for a $50 product with 20% discount targeting young professionals"
- **Engagement**: "What is the engagement rate for luxury brand launches among high-income consumers?"
- **Sentiment**: "Analyze sentiment for email marketing campaigns targeting tech-savvy early adopters"
- **Demographics**: "How do rural consumers react to holiday season promotions for fashion products?"
- **Influencer**: "Simulate conversion rates for influencer marketing of premium services to Gen Z"
- **Events**: "What is the consumer sentiment for product launches during economic crises?"
- **Video Ads**: "Analyze engagement for video ads promoting budget-friendly electronics to students"

## How It Works

### 1. NLP Context Extraction

The system analyzes your prompt to extract:
- **Audience**: Age, income, location, demographics
- **Product**: Type, tier, price points
- **Stimulus**: Marketing channels, pricing strategies, events, features

### 2. Consumer Generation

Creates synthetic consumers with realistic attributes:
- Demographic factors (age, income, location)
- Behavioral traits (price sensitivity, brand loyalty, tech savviness)
- Psychological factors (risk tolerance, social influence, impulse buying)

### 3. Probabilistic Simulation

Calculates metrics based on:
- Consumer attributes
- Context alignment
- Stimulus effectiveness
- Demographic fit

### 4. Metrics Output

Provides comprehensive analytics:
- **Conversion Rate**: Percentage of consumers who convert
- **Engagement Rate**: Percentage of engaged consumers
- **Sentiment Distribution**: Positive, neutral, negative sentiment percentages
- **Demographic Breakdowns**: Analysis by age, income, sensitivity

## API Endpoints

### `POST /simulate`
Run a simulation with a natural language prompt.

**Request:**
```json
{
  "prompt": "How do millennials respond to social media campaigns?",
  "num_consumers": 1000
}
```

**Response:**
```json
{
  "success": true,
  "context": {
    "audience": {...},
    "product": {...},
    "stimulus": {...}
  },
  "conversion_rate": 23.5,
  "engagement_rate": 45.2,
  "sentiment_distribution": {
    "positive": 60.0,
    "neutral": 30.0,
    "negative": 10.0
  },
  "metrics": {...}
}
```

### `GET /examples`
Get example prompts for inspiration.

### `GET /health`
Health check endpoint.

## UI Design

- **Large Central Prompt Box**: Focused input area for scenario descriptions
- **Metrics Dashboard**: Key metrics displayed prominently
- **Interactive Charts**: Beautiful visualizations below the prompt
- **Minimal Design**: Clean, elegant interface
- **Responsive**: Works on all device sizes

## Customization

### Adding New Metrics

Edit `backend/main.py` in `EnhancedSimulator.calculate_metrics()` to add new metrics.

### Enhancing NLP

Improve `AdvancedPromptParser.extract_context()` to extract more context from prompts.

### Adding Charts

Create new chart components in `frontend/components/` and add to `ChartsSection.tsx`.

## License

MIT

## Contributing

Contributions welcome! Please feel free to submit a Pull Request.

## Future Enhancements

- Integration with LLM APIs for better prompt understanding
- More sophisticated sentiment analysis
- Real-time simulation updates
- Export simulation results
- Comparison of multiple scenarios
- Historical data tracking
