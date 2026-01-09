watch()
{
    echo "Enter Episode Number:"
    read episode_number
    echo "Enter Video Quality:"
    read video_quality
    ani-cli -e $episode_number -q $video_quality $anime_name
}
single_download()
{
    ani-cli -d -e $episode_number -q $video_quality $anime_name
}
multiple_download()
{
    ani-cli -d -r $start-$end -q $video_quality $anime_name
}
download()
{
     cmd=(dialog --title "Download Anime" --keep-tite --menu "Select Options:" 22 76 16)
     options=(1 "Download Single Episode"
              2 "Download Multiple Episodes"
           )
     choices=$("${cmd[@]}" "${options[@]}" 2>&1 >/dev/tty)
     for choice in $choices
     do
                case $choice in
                    1)
                        echo "Enter Episode Number:"
                        read episode_number
                        echo "Enter Video Quality:"
                        read video_quality
                        single_download "$episode_number" "$video_quality" "$anime_name";;
                        
                    2)
                        echo "Enter Starting Episode:"
                        read start
                        echo "Enter Ending Episode:"
                        read end
                        echo "Enter Video Quality:"
                        read video_quality
                        multiple_download "$start" "$end" "$video_quality" "$anime_name";;
                esac
            done
            
            
}
