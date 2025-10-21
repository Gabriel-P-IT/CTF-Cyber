def decode_part(data):
    return ''.join(chr(c ^ 42) for c in data)

parts = [
    [99, 127, 126, 81, 126],
    [69, 95, 94, 117, 111],
    [89, 94, 117, 123, 95],
    [79, 89, 94, 67, 69],
    [68, 117, 78, 13, 23],
    [87]
]

flag = ''.join(decode_part(part) for part in parts)
print(flag)
