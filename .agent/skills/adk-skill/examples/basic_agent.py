import asyncio
from google.adk.agents import Agent
from google.adk.runners import InMemoryRunner

# Define a basic agent
basic_agent = Agent(
    name="basic_assistant",
    model="gemini-2.5-flash",
    description="A basic assistant agent",
    instruction="You are a helpful assistant. Provide concise and accurate answers."
)

async def main():
    # Create an InMemoryRunner for the agent
    runner = InMemoryRunner(
        app_name="basic_adk_app",
        agent=basic_agent
    )
    
    # Run the agent with a prompt
    prompt = "What is the capital of France?"
    print(f"User: {prompt}\n")
    
    response = await runner.run(prompt=prompt)
    
    # Check if the response was successful
    if response.turn_complete:
        print(f"Agent ({basic_agent.name}): {response.content.text}")
    else:
        print("Agent failed to complete the turn.")

if __name__ == "__main__":
    asyncio.run(main())
