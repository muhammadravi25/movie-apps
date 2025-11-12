import 'package:movie_app/data/model/cast.dart';
import 'package:movie_app/data/model/movie.dart';
import 'package:movie_app/data/source/genre_data_source.dart';

final movieList = [
  Movie(
      movieId: 'tt0245429',
      title: 'Sen to Chihiro no kamikakushi',
      duration: '2h 4m',
      language: 'Japanese',
      rating: 8.6,
      description: "During her family's move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches and spirits, and where humans are changed into beasts.",
      poster: 'images/movie/Sen_to_Chihiro_no_kamikakushi.jpg',
      thumbnail: 'images/movie/thumbnail_sen_to_chihiro.jpg',
      casts: const [
        Cast(
            name: 'Miyu Irino',
            imageProfile: 'images/cast/Miyu_Irino.jpg'
        ),
        Cast(
            name: 'Rumi Hiiragi',
            imageProfile: 'images/cast/Rumi_Hiiragi.jpg'
        ),
        Cast(
            name: 'Ryunosuke Kamiki',
            imageProfile: 'images/cast/Ryunosuke_Kamiki.jpg'
        ),
        Cast(
            name: "Yo Oizumi",
            imageProfile: 'images/cast/Yo_Oizumi.jpg'
        ),
      ],
      genres: [
        genreList[8],
        genreList[4],
        genreList[1]
      ],
    imdbUrl: "https://www.imdb.com/title/tt0245429"
  ),
  Movie(
      movieId: 'tt30144839',
      title: 'One Battle After Another',
      duration: '2h 41m',
      language: 'English',
      rating: 8.3,
      description: 'When their evil enemy resurfaces after 16 years, a group of ex-revolutionaries reunite to rescue the daughter of one of their own.',
      poster: 'images/movie/One_Battle_After_Another.jpg',
      thumbnail: 'images/movie/thumbnail_one_battle_after_another.jpg',
      casts: const [
        Cast(
            name: 'Leonardo DiCaprio',
            imageProfile: 'images/cast/Leonardo_DiCaprio.jpg'
        ),
        Cast(
            name: 'Sean Penn',
            imageProfile: 'images/cast/Sean_Penn.jpg'
        ),
        Cast(
            name: 'Regina Hall',
            imageProfile: 'images/cast/Regina_Hall.jpg'
        )
      ],
      genres: [
        genreList[5],
        genreList[3]
      ],
    imdbUrl: "https://www.imdb.com/title/tt30144839"
  ),
  Movie(
      movieId: 'tt5311514',
      title: 'Kimi no Na wa',
      duration: '1h 46m',
      language: 'Japanese',
      rating: 8.4,
      description: 'Two teenagers share a profound, magical connection upon discovering they are swapping bodies. Things manage to become even more complicated when the boy and girl decide to meet in person.',
      poster: 'images/movie/kimi_no_nawa.jpg',
      thumbnail: 'images/movie/thumbnail_kimi_no_nawa.jpg',
      casts: const [
        Cast(
            name: 'Ryonosuke Kamiki',
            imageProfile: 'images/cast/Ryunosuke_Kamiki.jpg'
        ),
        Cast(
            name: 'Mone Kamishiraishi',
            imageProfile: 'images/cast/Mone_Kamishiraishi.jpg'
        ),
        Cast(
            name: 'Ryo Narita',
            imageProfile: 'images/cast/Ryo_Narita.jpg'
        ),
        Cast(
            name: 'Aoi Yuki',
            imageProfile: 'images/cast/Aoi_Yuki.jpg'
        ),
        Cast(
            name: 'Nobunaga Shimazaki',
            imageProfile: 'images/cast/Nobunaga_Shimazaki.jpg'
        ),
      ],
      genres: [
        genreList[8],
        genreList[4],
        genreList[3],
        genreList[6],
        genreList[9],
        genreList[10]
      ],
      imdbUrl: 'https://www.imdb.com/title/tt5311514'
  ),
  Movie(
      movieId: 'tt5323662',
      title: 'Koe no Katachi',
      duration: '2h 10m',
      language: 'Japanese',
      rating: 8.2,
      description: 'A deaf girl, Shoko, is bullied by the popular Shoya. As Shoya continues to bully Shoko, the class turns its back on him. Shoko transfers and Shoya grows up as an outcast. Alone and depressed, the regretful Shoya finds Shoko to make amends.',
      poster: 'images/movie/Koe_no_Katachi.jpg',
      thumbnail: 'images/movie/thumbnail_Koe_no_Katachi.jpg',
      casts: const [
        Cast(
            name: 'Miyu Irino',
            imageProfile: 'images/cast/Miyu_Irino.jpg'
        ),
        Cast(
            name: 'Saori Hayami',
            imageProfile: 'images/cast/Saori_Hayami.jpg'
        ),
        Cast(
            name: 'Aoi Yuki',
            imageProfile: 'images/cast/Aoi_Yuki.jpg'
        ),
        Cast(
            name: 'Yui Ishikawa',
            imageProfile: 'images/cast/Yui_Ishikawa.jpg'
        )
      ],
      genres: [
        genreList[4],
        genreList[8],
        genreList[7],
        genreList[3]
      ],
      imdbUrl: 'https://www.imdb.com/title/tt5323662'
  ),
];