PlayFast: Production-ready PlayFramework Template
==================================================

[![Test](https://github.com/tanin47/playfast/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/tanin47/book-of-revenue/actions/workflows/test.yml)

PlayFast is an [omakase-style](https://dhh.dk/2012/rails-is-omakase.html)
production-ready [PlayFramework](https://www.playframework.com/) template that makes you productive.

You can see the demo here: https://play.nanakorn.com

It comes with libraries and code conventions that help you get started quickly and be productive.
Setting up all these components and conventions would take from hours to weeks.
You can clone the repository, run it locally, run tests, and deploy a working version within minutes.

The showcase websites are:

* [BangkokProp.com](https://bangkokprop.com): a Bangkok Property Rentals & Sales website that pulls 4,000+ listings from
  Facebook Groups.
* [SummerArea.com](https://summerarea.com): a US-based Sublease Rentals website that pulls hundreds of listings from
  Facebook Groups.
* [AiAtYourFingertip.com](https://aiatyourfingertip.com): AI Chat at Your Fingertips on Desktop
* [Book of Revenue](https://bookofrevenue.com): an open-source revenue recognition and analytics for Stripe

How to use
-----------

1. Clone the repository with: `git clone https://github.com/tanin47/playframework-template`
2. Install jdk, scala, and sbt. [SDKMAN](https://sdkman.io/) is recommended for managing multiple JDKs, and GraalVM
   21.0.7 for JVM.

- `sdk install java 21.0.7-graal -y`
- `sdk install scala 3.3.5`
- `sdk install sbt 1.11.1`

3. Install node and npm. [NVM](https://github.com/nvm-sh/nvm) is recommended for managing multiple Node versions.

- `nvm install 22`, `nvm alias default 22`, and `nvm use 22`

5. Install [Docker](https://docs.docker.com/get-docker/). Postgres runs in Docker for both dev and test.
6. Run `npm install` in order to install all npm packages.
7. Run `./setup/run_postgres.sh` in a separate terminal to start Postgres on port 5432 (stays in the foreground; Ctrl+C
   to stop).

- It creates the `play_fast_dev` and `play_fast_test` databases on first run. Data persists in the `play_fast_pgdata`
  Docker volume; run `docker volume rm play_fast_pgdata` to reset.
- Stop any locally installed Postgres first (e.g. `brew services stop postgresql`) to free port 5432.

7. Open 3 terminal windows:

- Run `sbt run` for Play server (Hot-Reloading enabled).
- Run `npm run hmr` for JS/CSS/Svelte (Hot-Reloading enabled).
- Run `sbt 'runMain background.JobRunrMain dev'` for background processing. No Hot-Reloading.

8. Visit http://localhost:9000
9. `sbt test` to run all tests.
10. To publish a production Docker image for deployment: `sbt stage docker:publish`

Features
----------

Here are the main features:

1. Modern JavaScripts framework integration (Svelte + TailwindCSS + DaisyUI) with Hot-Module Reloading (HMR) and
   Typescript support for local dev.
2. Deployment pipeline to Dokploy, which should be easily adaptable to Render.com and Heroku.
3. Postgres integration that supports Enum.
4. [JobRunr](https://github.com/jobrunr/jobrunr), the background job framework, is installed with a job example.
5. Test frameworks with browser testing.
6. Pre-configured scalafmt and scalafix.
7. (not done yet) Github Actions configuration with sharded tests.

It also includes multiple code conventions that I've used over the years like:

1. Processing a JSON data in POST request and propagating validation errors.
2. Passing the data between frontend and backend in a semi-strong typed manner.
3. Accessing a database and avoid the N+1 queries using the hydration pattern.

Other small features:

* Support mocking time in test
* Always redirect to https.
* [Backdoor](https://github.com/tanin47/backdoor), a database management tool, is installed.
* Logging is setup to log every request.

Request a feature or have a question?
--------------------------------------

Please file an issue if you would like PlayFast to expand to support a library and framework that you
want or if you have any question.
