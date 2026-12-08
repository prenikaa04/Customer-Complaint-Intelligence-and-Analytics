
# Running the interactive customer complaints intelligence assistant

from assistant import ask_complaint_assistant


def main():

    print("=" * 60)
    print("CUSTOMER COMPLAINTS INTELLIGENCE ASSISTANT")
    print("=" * 60)

    print("\nAsk questions about customer complaints.")
    print("Type 'exit' to end the session.")

    while True:

        user_question = input("\nYou: ").strip()

        if user_question.lower() == "exit":
            print("\nThank you for using the assistant. Goodbye!")
            break

        if not user_question:
            print("Please enter a question.")
            continue

        answer = ask_complaint_assistant(user_question)

        print("\nAI Assistant:", answer)


if __name__ == "__main__":
    main()
