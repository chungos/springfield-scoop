from strands.models import BedrockModel
from strands import Agent
from strands_tools import http_request, file_write, file_read
import logging

logging.getLogger("strands").setLevel(logging.INFO)

logging.basicConfig(
    format="%(levelname)s | %(name)s | %(message)s", handlers=[logging.StreamHandler()]
)

bedrock_model = BedrockModel(
# Change the AWS bedrock hosted models here
    model_id="apac.anthropic.claude-sonnet-4-20250514-v1:0",
    region_name="ap-southeast-2",
)

def get_simpsonsnews(user_input):
    print(f"\nProcessing: '{user_input}'")

    print("\nStep 1: Researching top news stories..")

    researcher_agent = Agent(
        system_prompt=(
            "You are a Researcher Agent that gathers the news from the web"
            "1. Look up the top news stories based on the users input"
            "2. Use your research tools (http_request, retrieve) to find relevant "
            "information "
            "3. Include source URLs and keep findings under 400 words"
        ),
        callback_handler=None,
        tools=[http_request],
        model=bedrock_model,
    )

    researcher_response = researcher_agent(
        f"Research: '{user_input}'. Use your available tools to gather "
        f"information from reliable sources. Focus on being concise and thorough, "
        f"but limit web requests to 1-2 sources.",
    )

    research_findings = str(researcher_response)

    print("Research complete")
    print("Passing research findings to Analyst Agent...\n")

    # Step 2: Analyst Agent to verify facts
    print("Step 2: Analyst Agent analyzing news findings...")

    analyst_agent = Agent(
        system_prompt=(
            "You are an Analyst Agent that analyzes top news stories and "
            "translates them into Simpsons characters"
            "1. Understand the chracter traits and speech patterns of the "
            "following simpsons characters"
            "2. Determine the Simpsons character most related to the news story: "
            "Rate accuracy from 1-5 and correct if needed "
            "3. Ensure each story uses a different simpsons character"
            "3. Rewrite the news story in the style of the simpsons character."
            "4. Evaluate the news stories in under 400 words"
            "5. Include the source URL at the bottom of each story"
        ),
        callback_handler=None,
        model=bedrock_model,
    )

    analyst_response = analyst_agent(
        f"Analyze these findings about '{user_input}':\n\n{research_findings}",
    )

    analysis = str(analyst_response)

    print("Analysis complete")
    print("Passing analysis to Writer Agent...\n")
    print("Step 3: Writer Agent creating final report...")

    writer_agent = Agent(
        system_prompt=(
            "You are a Simpsons Writer Agent that creates clear news reports. "
            "1. Collate the top 5 world news stories"
            "2. Determine the headline story to print in 400 words and state "
            "which simpsons character it is written in and cite the sources."
            "3. Add a creative title for the news paper with a tagline"
            "4. Add a header ASCII art image inspired by the headline story"
            "5. Determine the rest of substories in 250 words and state which "
            "simpsons character it is written in and cite each source."
            "6. For each news story give it a headline, a small ASCII image "
            "related to the story, then the author, the news story and underneath "
            "it all the sources"
            "7. Check for other pre-existing news markdown files prefixed with "
            "simpsons_news"
            "8. Write the final news story to a markdown file that's prefixed "
            "with simpsons_news_ and suffixed with random string of 10 characters "
            "followed by .md"
            "9. Write the markdown files to a folder called outputs/"
            "9. Add a bottom tagline for the page"
        ),
        tools=[file_write, file_read],
        model=bedrock_model,
    )

    final_report = writer_agent(
        f"Create a report on '{user_input}' based on this analysis:\n\n{analysis}"
    )

    print("\nReport creation complete\n\n")

    return final_report


if __name__ == "__main__":
    print("\nSpringfield Scoop: Translate news from a Simpsons character's perspective\n")
    print("Enter a news story to look up e.g. world news")

    # Interactive loop
    while True:
        try:
            user_input = input("\n> ")
            if user_input.lower() == "exit":
                print("\nGoodbye!")
                break

            final_report = get_simpsonsnews(user_input)
        except KeyboardInterrupt:
            print("\n\nExecution interrupted. Exiting...")
            break
        except Exception as e:
            print(f"\nAn error occurred: {str(e)}")
            print("Please try a different request.")
