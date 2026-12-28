name: build
on: [push, workflow_dispatch]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: unzip -o OrePowers-project.zip
      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: 25
      - uses: gradle/actions/setup-gradle@v4
        with:
          gradle-version: 9.8.0
      - run: gradle build
        working-directory: OrePowers
      - uses: actions/upload-artifact@v4
        with:
          name: OrePowers-jar
          path: OrePowers/build/libs/*.jar
