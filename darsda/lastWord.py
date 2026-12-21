def lengthOfLastWord(s):
    s.strip() 
    return len(s.split()[-1])


s = "Hello World"
print(lengthOfLastWord(s))