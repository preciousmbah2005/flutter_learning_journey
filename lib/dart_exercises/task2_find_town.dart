String? findTown(String code) {
  if (code == 'YAO') {
    return 'Yaoundé';
  } else if (code == 'DOU') {
    return 'Douala';
  } else if (code == 'BAM') {
    return 'Bamenda';
  } else {
    return null;
  }
}

void main() {
  print(findTown('YAO') ?? 'Town not found');
  print(findTown('DOU') ?? 'Town not found');
  print(findTown('BAM') ?? 'Town not found');
  print(findTown('XYZ') ?? 'Town not found'); // This will return null
}

