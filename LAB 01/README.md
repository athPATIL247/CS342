# Image Encoder–Decoder (Spatial and Intensity Resolution)
This project demonstrates spatial sampling and intensity quantization using a simple image encoder–decoder implemented in MATLAB.

## Steps to Execute

1. Open MATLAB (MATLAB Online or MATLAB Desktop).

2. Ensure the following files are present in the same working directory:
   - encoder.m
   - decoder.m
   - an input image (.jpg / .png / .bmp)

3. Run the encoder:
   encoder

   - Select the image when prompted.
   - Choose the spatial resolution (100×100, 200×200, 400×400, or 800×800).
   - Choose the intensity resolution (1-bit, 2-bit, 4-bit, or 8-bit).
   - This generates the encoded file: encoded_image.mat

4. Run the decoder:
   decoder

   - The decoded image is reconstructed and displayed.

