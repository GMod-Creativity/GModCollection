<?php

function findexts($filename) 
{ 
	$filename = strtolower($filename) ; 
	$exts = split("[/\\.]", $filename) ; 
	$n = count($exts)-1; 
	$exts = $exts[$n]; 
	return $exts; 
}

if(isset($_GET['i'])) {
	$source_file = $_GET['i'];
	$source_file = str_replace("HTTP","http://",$source_file);
	$source_file = str_replace("%20"," ",$source_file);
}

$ext=findexts($source_file);

if($ext=="jpg"||$ext=="jpeg") {
	$im2 = imagecreatefromjpeg($source_file);
}
if($ext=="png") {
	$im2 = imagecreatefrompng($source_file);
}
if($ext=="gif") {
	$im2 = imagecreatefromgif($source_file);
}

$imgw = imagesx($im2);
$imgh = imagesy($im2);

$size=128;

if($imgw>$imgh) {
	$dest_width=$size;
	$dest_height=round(($imgh/$imgw)*$size);
	$x=0;
	$y=round(($size-$dest_height)/2);
}
if($imgh>$imgw) {
	$dest_width=round(($imgw/$imgh)*$size);
	$dest_height=$size;
	$x=round(($size-$dest_width)/2);
	$y=0;
}
if($imgw==$imgh) {
	$dest_width=$size;
	$dest_height=$size;
	$x=0;
	$y=0;
}

$im = imagecreatetruecolor($size,$size); 
imagecopyresampled($im, $im2, $x, $y, 0, 0, $dest_width, $dest_height, $imgw, $imgh); 

for ($j=0; $j<$size; $j++)
{
        for ($i=0; $i<$size; $i++)
        {

                $rgb = ImageColorAt($im, $i, $j); 
                
                $rr = ($rgb >> 16) & 0xFF;
                $gg = ($rgb >> 8) & 0xFF;
                $bb = $rgb & 0xFF;
		
		$col=round($rr/255*9).round($gg/255*9).round($bb/255*9);
		$string=$string.$col;
        }
}

$string=trim($string);

$fname = "C:\Program Files\Steam\steamapps\<YOUR USERNAME>\garrysmod\garrysmod\data\e2files\colorimages_vvoman_pl.txt";
$fhandle = fopen($fname,"w");
fwrite($fhandle,$string);
fclose($fhandle);

imagedestroy($im);
imagedestroy($im2);

echo "URL: ".$source_file."\nImage generated!\nFilesize: ".filesize($fname)." bytes.\nby VVoMan_PL\n";
?>
