# 🍩 Springfield Scoop 📰
*"All the News That's Fit to D'oh!"*

An experimental Python application that transforms real-world news into stories written from the perspectives of beloved Simpsons characters. Using AWS Bedrock with Claude-4, this project  blends current events and the Simpsons humour.

[Click here for an example generated Springfield Scoop news report](./example_output/simpsons_news_w0nd3rfu17h.md)
## 🎯 What It Does

Springfield Scoop takes any news topic or category you're interested in and:
1. **Researches** current news stories from the web
2. **Analyses** the content and matches stories to appropriate Simpsons characters
3. **Transforms** the news into character-specific writing styles
4. **Generates** a complete newspaper-style markdown file with ASCII art and proper citations

## 🏗️ Architecture

The application uses a multi-agent workflow powered by AWS Bedrock and Claude-4:

```mermaid
graph TD
    A[User Input:<br>News Category] --> B[Researcher Agent]
    B -->|AWS Bedrock<br>Claude-4| C[Web Research<br>& Data Gathering]
    C --> D[Analyst Agent]
    D -->|AWS Bedrock<br>Claude-4| E[Character Matching<br>& Analysis]
    E --> F[Writer Agent]
    F -->|AWS Bedrock<br>Claude-4| G[Generate Newspaper<br>with ASCII Art]
    G --> H[Markdown Output<br>File Creation]
    
    classDef inputOutput fill:#FEE0D2,stroke:#E6550D,color:#E6550D
    classDef components fill:#E6E6FA,stroke:#756BB1,color:#756BB1
    classDef process fill:#EAF5EA,stroke:#C6E7C6,color:#77AD77
    classDef data fill:#EFF3FF,stroke:#9ECAE1,color:#3182BD
    
    class A,H inputOutput
    class B,D,F components
    class C,E,G process
```

### Agent Workflow

1. **Researcher Agent**: Gathers current news stories from reliable web sources based on user input
2. **Analyst Agent**: Analyses the news content and determines which Simpsons characters best match each story
3. **Writer Agent**: Creates the final newspaper-style report with headlines, ASCII art, character-specific writing, and proper source citations

## 🛠️ Prerequisites

- **Python 3.8+**
- **UV Package Manager** (automatically installed if not present)
- **AWS Account** with Bedrock access configured
- **AWS Credentials** properly set up for Claude-4 access in `ap-southeast-2` region

## 📦 Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone git@github.com:chungos/springfield-scoop.git
   cd springfield-scoop
   ```

2. **Install dependencies and set up virtual environment:**
   ```bash
   make install
   ```
   This will:
   - Install UV package manager if not present
   - Create a virtual environment
   - Install all required dependencies
   - Set up the project in development mode

3. **Configure AWS credentials** (if not already done):
   ```bash
   aws configure
   ```
   Ensure your credentials have access to AWS Bedrock with Claude-4 in the `ap-southeast-2` region.

## 🚀 Usage


Run the application:

```bash
make run
```

This runs `main.py` script which outputs the following pre-defined news categories:

- Top world news
- Australian news
- Sports news
- Tech news
- Arts and culture news
- Weird, wonderful and uplifting news

You can modify these by changing the `get_simpsonsnews()` calls to any topics you prefer in `main.py` e.g. 

```python
get_simpsonsnews("Politics")
get_simpsonsnews("Business")
get_simpsonsnews("Uplifting news")
```

## 📄 Output Format

Generated news files are saved as markdown files in the `outputs/` directory with the naming pattern:
```
simpsons_news_[random_string].md
```

Each file contains:
- **Creative newspaper title** with tagline
- **Header ASCII art** related to the main story
- **Headline story** (400 words) written by an appropriate Simpsons character
- **Additional stories** (250 words each) by different characters
- **ASCII art** for each story section
- **Proper source citations** for all news content
- **Character attribution** for each story

### Example Characters Used
- **Professor Frink**: Science and technology news
- **Kent Brockman**: Breaking news and politics
- **Lisa Simpson**: Environmental and social issues
- **Mr. Burns**: Business and economics
- **Barney Gumble**: Human interest stories
- **Comic Book Guy**: Entertainment and pop culture
- And many more based on story relevance!

## 🔧 Development

### Available Make Commands

```bash
make help          # Show all available commands
make install       # Install dependencies and set up environment
make run           # Execute the main application
make clean         # Remove cache files and virtual environment
make build         # Build distribution packages
make status        # Show project status
```

### Development Workflow

1. **Set up development environment:**
   ```bash
   make install
   ```

2. **Make your changes** to the news categories in `main.py.`  

3. **Format and lint your code:**
   ```bash
   make format
   make lint
   ```

4. **Test your changes:**
   ```bash
   make run
   ```

### Project Structure

```
springfield-scoop/
├── src/
│   └── springfield_scoop/
│       └── simpsons_news.py    # Main application logic
├── example_outputs/            # Generated news files
├── main.py                     # Entry point with example categories
├── Makefile                    # Development commands
├── requirements.txt            # Python dependencies
├── pyproject.toml             # Project configuration
└── README.md                  # This file
```

## 🔑 Key Dependencies

- **strands**: Agent framework for multi-agent workflows
- **strands-tools**: Tools for HTTP requests and file operations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run `make format` and `make lint`
5. Submit a pull request

## 📝 License

This project is licensed under the terms specified in the LICENSE file.

---

*"In this house, we obey the laws of thermodynamics... and journalism!"* - Professor Frink
