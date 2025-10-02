#A Simple Math Challenge with Random Outcomes

import random;

walker MathChallenge {
    has answer: int;

    can start with `root entry;
    can check_answer with turn entry;
}

node turn {
    has a: int;
    has b: int;
    has correct_answer: int;
}

with entry:__main__ {
    print("Let's start our simple Simple Math Challenge!");
    root spawn MathChallenge(random.randint(1, 10));
    root spawn MathChallenge(random.randint(1, 20));
    root spawn MathChallenge(random.randint(1, 40));
    root spawn MathChallenge(random.randint(1, 50));
}

impl MathChallenge.start {
    let a = random.randint(1, 50);
    let b = random.randint(1, 50);
    let ans = a + b;
    next = root ++> turn(a, b, ans);
    visit next;
}

impl MathChallenge.check_answer {
    if [-->] {
        visit [-->];
    } else {
        print("What is (here.a) + (here.b)?");

        # Simulate random correctness
        let simulated_correct = random.choice([True, False]);

        if simulated_correct {
            print("Yaaay you have the correct response.");
            disengage;
        } else {
            print("Ooops your answer is incorrect please try again. Here's a new question!");

            let a = random.randint(1, 50);
            let b = random.randint(1, 50);
            let ans = a + b;
            here ++> turn(a, b, ans);
        }
    }
}
