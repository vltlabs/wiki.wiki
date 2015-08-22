# Rails engineering process 

At VLT Labs we employ Continuous Development

1. CircleCI to run test
2. Create a heroku staging and heroku production server
3. Features on their own branch
4. Bugs on their own branch
5. Send pull request for CR
6. Push branch to staging for testing purposes (done by PM)
7. Rebase from master at feature branch (Rebase, not merge, for cleaner project history)
8. Merge feature branch at master
9. Push master to staging for testing purposes again
10. Deploy to production