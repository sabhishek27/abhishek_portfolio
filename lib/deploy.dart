import 'dart:io';

Future<void> main() async {
  const repoName = 'profile';
  const branch = 'gh-pages';
  var commitCreated = false;

  try {
    // 1. Build Flutter web
    await runCommand('flutter', ['build', 'web', '--base-href', '/$repoName/']);

    // 2. Force-add build/web (bypasses .gitignore) and commit
    await runCommand('git', ['add', '-f', 'build/web']);
    await runCommand('git', ['commit', '-m', 'chore: temporary web build']);
    commitCreated = true;

    // 3. Get the commit hash from git subtree split
    print('Splitting build/web subtree...');
    final splitResult = await Process.run(
      'git',
      ['subtree', 'split', '--prefix', 'build/web'],
      runInShell: true,
    );

    if (splitResult.exitCode != 0) {
      stderr.writeln('Subtree split failed:\n${splitResult.stderr}');
      exit(splitResult.exitCode);
    }

    final commitHash = splitResult.stdout.toString().trim();

    // 4. Force push the commit hash to the target branch
    await runCommand('git', ['push', 'origin', '$commitHash:$branch', '--force']);

    print('Successfully deployed to $branch!');
  } finally {
    // 5. Cleanup: Undo the temporary commit and unstage build/web
    if (commitCreated) {
      print('Cleaning up temporary commit...');
      await runCommand('git', ['reset', '--soft', 'HEAD~1']);
      await runCommand('git', ['reset', 'HEAD', 'build/web']);
    }
  }
}

Future<void> runCommand(String executable, List<String> arguments) async {
  print('Running: $executable ${arguments.join(' ')}');
  final result = await Process.run(executable, arguments, runInShell: true);

  if (result.stdout.toString().isNotEmpty) print(result.stdout);

  if (result.exitCode != 0) {
    stderr.writeln('Command failed:\n${result.stderr}');
    exit(result.exitCode);
  }
}
