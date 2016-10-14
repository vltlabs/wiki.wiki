# General Development Workflow

1. Your PMs or Team Lead will create TODO cards and assign them to you in Trello.
2. You will estimate how long each card will take to do, legit values are 30 minutes, 1 hour, 2 hours, 4 hours(0.5 day) or 8 hours( 1 day), anything longer and that card either needs to be broken down, or you need to get help from another dev in order to be more efficient.
3. You are expected to deliver a complete ERD at the end of the design phase of the project.
4. Each card in Trello is considered 1 TODO, in our git repo, each TODO should be it's own branch, NO ONE codes on the master. No one. Not even TC Wu is allowed to code directly on master.
5. The master branch is expected to be deployable at any given time
6. Before you push your branch to the remote repo, ie GitHub or GitLab. You're are expected to fix merge errors from recent changes to the master. This is how you do it.
    1. git checkout my-branch   # gets you "on branch my-branch"
    2. git fetch origin         # gets you up to date with origin
    3. git merge origin/master
7. Fix whatever merge conflicts you encounter then push
8. You are expected to write unit tests to 100% coverage of all code.
9. We do breadth to depth unit testing, that means everything should be covered first, then the complexity of the code is covered. For example, a rails controller can be simply tested by checking if it has returned a 200.

