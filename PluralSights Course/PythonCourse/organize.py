import os
import shutil

# Path to Desktop (Windows)
DESKTOP_PATH = os.path.join(os.path.expanduser("~"), "Desktop")
print('desktop path:', DESKTOP_PATH)
# File type categories
FILE_CATEGORIES = {
    "Images": [".jpg", ".jpeg", ".png", ".gif", ".bmp", ".svg"],
    "Documents": [".pdf", ".docx", ".doc", ".txt", ".xlsx", ".pptx"],
    "Archives": [".zip", ".rar", ".7z", ".tar", ".gz"],
    "Audio": [".mp3", ".wav", ".flac", ".aac"],
    "Video": [".mp4", ".mkv", ".avi", ".mov"],
    "Programs": [".exe", ".msi"],
}

def organize_desktop():
    for item in os.listdir(DESKTOP_PATH):
        item_path = os.path.join(DESKTOP_PATH, item)
        print('item_path: ', item_path)
        # Skip folders
        if os.path.isdir(item_path):
            continue

        file_extension = os.path.splitext(item)[1].lower()
        moved = False

        for folder, extensions in FILE_CATEGORIES.items():
            if file_extension in extensions:
                folder_path = os.path.join(DESKTOP_PATH, folder)
                os.makedirs(folder_path, exist_ok=True)
                shutil.move(item_path, folder_path)
                moved = True
                break

        # Move uncategorized files
        if not moved:
            other_path = os.path.join(DESKTOP_PATH, "Others")
            os.makedirs(other_path, exist_ok=True)
            shutil.move(item_path, other_path)

    print("Desktop organized successfully!")

if __name__ == "__main__":
    organize_desktop()
