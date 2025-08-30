#!/bin/bash

# Image Optimization Script for Blog Posts
# This script finds post folders without optimized directories and creates optimized versions of all images

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
POSTS_DIR="assets/images/posts"
QUALITY=85

echo -e "${BLUE}🖼️  Starting image optimization process...${NC}\n"

# Check if required tools are available
if ! command -v cwebp &> /dev/null; then
    echo -e "${RED}❌ cwebp not found. Installing WebP tools...${NC}"
    if command -v brew &> /dev/null; then
        brew install webp
    elif command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y webp
    elif command -v yum &> /dev/null; then
        sudo yum install -y libwebp-tools
    else
        echo -e "${RED}❌ Cannot install WebP tools automatically. Please install manually.${NC}"
        exit 1
    fi
fi

# Check for image conversion tool (ImageMagick or sips on macOS)
CONVERT_TOOL=""
if command -v sips &> /dev/null; then
    CONVERT_TOOL="sips"
elif command -v convert &> /dev/null; then
    CONVERT_TOOL="imagemagick"
else
    echo -e "${YELLOW}⚠️  No image conversion tool found. Installing ImageMagick...${NC}"
    if command -v brew &> /dev/null; then
        brew install imagemagick
        CONVERT_TOOL="imagemagick"
    elif command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y imagemagick
        CONVERT_TOOL="imagemagick"
    elif command -v yum &> /dev/null; then
        sudo yum install -y ImageMagick
        CONVERT_TOOL="imagemagick"
    else
        echo -e "${RED}❌ Cannot install ImageMagick automatically. Please install manually.${NC}"
        exit 1
    fi
fi

# Function to resize image based on available tool
resize_image() {
    local input_file="$1"
    local output_file="$2"
    local width="$3"
    
    if [[ "$CONVERT_TOOL" == "sips" ]]; then
        sips -Z "$width" "$input_file" --out "$output_file" >/dev/null 2>&1
    elif [[ "$CONVERT_TOOL" == "imagemagick" ]]; then
        convert "$input_file" -resize "${width}x" "$output_file" 2>/dev/null
    fi
}

# Function to optimize a single image
optimize_image() {
    local input_file="$1"
    local output_dir="$2"
    local filename=$(basename "$input_file")
    local name="${filename%.*}"
    local ext="${filename##*.}"
    
    echo -e "  ${YELLOW}📷 Processing: $filename${NC}"
    
    # Convert to WebP
    cwebp -q $QUALITY "$input_file" -o "$output_dir/${name}.webp" 2>/dev/null
    
    # Create different sizes for main images (likely hero images)
    if [[ "$filename" == *"hero"* ]] || [[ "$filename" == *"main"* ]] || [[ "$filename" == *"cover"* ]]; then
        echo -e "    ${BLUE}📱 Creating responsive versions...${NC}"
        
        # Mobile version (400px width)
        resize_image "$input_file" "$output_dir/${name}-400.jpg" 400
        
        # Tablet version (800px width)  
        resize_image "$input_file" "$output_dir/${name}-800.jpg" 800
        
        # Desktop version (1200px width)
        resize_image "$input_file" "$output_dir/${name}-1200.jpg" 1200
    fi
    
    # Get file sizes for comparison
    original_size=$(stat -c%s "$input_file" 2>/dev/null || stat -f%z "$input_file" 2>/dev/null || echo "0")
    webp_size=$(stat -c%s "$output_dir/${name}.webp" 2>/dev/null || stat -f%z "$output_dir/${name}.webp" 2>/dev/null || echo "0")
    
    if [ "$webp_size" -gt 0 ] && [ "$original_size" -gt 0 ]; then
        savings=$((100 - (webp_size * 100 / original_size)))
        echo -e "    ${GREEN}✅ WebP: $(numfmt --to=iec $webp_size 2>/dev/null || echo "$webp_size bytes") (${savings}% smaller)${NC}"
    fi
}

# Main processing function
process_post_folder() {
    local post_folder="$1"
    local post_name=$(basename "$post_folder")
    
    echo -e "${BLUE}📁 Processing post: $post_name${NC}"
    
    # Create optimized directory
    local optimized_dir="$post_folder/optimized"
    mkdir -p "$optimized_dir"
    
    # Count images to process
    local image_count=$(find "$post_folder" -maxdepth 1 \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" \) | wc -l)
    
    if [ "$image_count" -eq 0 ]; then
        echo -e "  ${YELLOW}⚠️  No images found to optimize${NC}"
        return
    fi
    
    echo -e "  ${GREEN}Found $image_count images to optimize${NC}"
    
    # Process each image
    find "$post_folder" -maxdepth 1 \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" \) | while read -r image_file; do
        optimize_image "$image_file" "$optimized_dir"
    done
    
    echo -e "  ${GREEN}✅ Completed optimization for $post_name${NC}\n"
}

# Find all post folders without optimized directories
echo -e "${BLUE}🔍 Scanning for post folders without optimization...${NC}\n"

if [ ! -d "$POSTS_DIR" ]; then
    echo -e "${RED}❌ Posts directory not found: $POSTS_DIR${NC}"
    exit 1
fi

processed_count=0

for post_folder in "$POSTS_DIR"/*/; do
    if [ -d "$post_folder" ]; then
        post_name=$(basename "$post_folder")
        optimized_dir="$post_folder/optimized"
        
        # Skip if optimized directory already exists and has files
        if [ -d "$optimized_dir" ] && [ "$(ls -A "$optimized_dir" 2>/dev/null)" ]; then
            echo -e "${YELLOW}⏭️  Skipping $post_name (already optimized)${NC}"
            continue
        fi
        
        process_post_folder "$post_folder"
        ((processed_count++))
    fi
done

if [ "$processed_count" -eq 0 ]; then
    echo -e "${YELLOW}✨ No post folders found that need optimization${NC}"
else
    echo -e "${GREEN}🎉 Successfully processed $processed_count post folder(s)${NC}"
fi

echo -e "\n${BLUE}📊 Optimization complete!${NC}"
echo -e "${YELLOW}💡 Don't forget to update your markdown files to use the optimized images${NC}"