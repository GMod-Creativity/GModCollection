<!--
------------
INSTRUCTIONS:
------------

1. Change the appid variable to your yahoo appid.

2. Upload this file to a server
http://www.gangleidersden.com/dlbs/imagegen.php
3. Refer to the instructions in the expression 2 file.

-------
LICENSE:
-------

Multi Function Chat Image Loader
Copyright (C) 2010 dlb1
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.
-->

<?php
$filename = $_GET["url"]; #gets the url value from the url
$width = $_GET["res"]; #gets the res value from the url for width
$height = $_GET["res"]; #gets the res value from the url for height
$mode = $_GET["mode"]; #gets the mode from the url
$misc = $_GET["misc"]; #gets any misc data from the url
$appid = "<appid here>"; #your yahoo appid key
if ( $mode == 1 ) { #if in mode 1 (map)
	$filename = "http://maps.google.com/maps/api/staticmap?center=".$filename."&zoom=".$misc."&size=256x256&maptype=hybrid&sensor=false&format=png32"; #use the google api accordingly
}
elseif ( $mode == 2 ) { #if in mode 2 (image search)
	$request = "http://search.yahooapis.com/ImageSearchService/V1/imageSearch?appid=".$appid."&query=".$filename."&results=".strval(intval($misc)+1)."&output=php"; #get the yahoo php encoded image api result
	$response = file_get_contents($request); #get the contents of the api file
	$phpobj = unserialize($response); #decode the api file
	$filename = $phpobj['ResultSet']['Result'][$misc]['Url']; #the the url from the resulting array
}
$image_info = getimagesize($filename); #get the size of the image
$image_type = $image_info[2]; #get the type of the image
list($prevwidth, $prevheight) = getimagesize($filename); #get the width and height of the image
if( $image_type == IMAGETYPE_JPEG ) { #if the image type is jpeg
	$image = imagecreatefromjpeg($filename); #get an image item from a jpeg
} 
elseif( $image_type == IMAGETYPE_GIF ) { #if the image type is gif
	$image = imagecreatefromgif($filename); #get an image item from a gif
} 
elseif( $image_type == IMAGETYPE_PNG ) { #if the image type is png
	$image = imagecreatefrompng($filename); #get an image item from a png
}
$new_image = imagecreatetruecolor($width, $height); #create a new full colour image
imagecopyresampled($new_image, $image, 0, 0, 0, 0, $width, $height, $prevwidth, $prevheight); #resize the image to the correct resoloution
$img = $new_image; #make the img variable the new image

$string = ""; #create the string variable
for ($y=0;$y<$height;$y++) #loop for the height of the image
{
    for ($x=0;$x<$width;$x++) #loop for the width of the image
    {
        $px = imagecolorat($img,$x,$y); #get the colour of a pixel
        $r = floor(($px >> 16) & 0xFF); #get the r value of that pixel
        $g = floor(($px >> 8) & 0xFF); #get the g value of that pixel
        $b = floor($px & 0xFF); #get the b value of that pixel
		$t = $r*65536 + $g*256 + $b; #create the final value for the digi screen
        $string.="$t"; #append to the string the final value
		$string.="\n"; #append to the string a newline character
    }
}
print $string; #print the string
?>
