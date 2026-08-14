function scr_text_data_jp(){
	var _id = argument[0];
	
	var _menu_prefix = "<gui true><skip><scale 2>";
	var _settings_prefix = "<gui true><skip>";
	var _dialog_prefix = "<gui true><confirmable true><skippable true><space_y 10><color white>";
	var _diary_prefix = "<gui true><skip><color black>";
	
	switch (_id)
	{
		#region test
			case "test.0":
				scr_text_add(_dialog_prefix + "これはテストです。");
			break;
			case "test.effect":
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.FLOAT) + ">float<alpha 0.5>エフェクトテスト。");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.ROTATE) + ">rotateエフェクトテスト。");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.SHAKE) + ">shakeエフェクトテスト。");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.NONE) + ">エフェクト無し。&改行1&改行2");
			break;
			case "test.button_sprite":
				scr_text_add(_dialog_prefix + "<sprite spr_button 1>ボタン。");
			break;
		#endregion
		
		#region others
			case "title.warn":
				scr_text_add(_menu_prefix + "注意");
			break;
			case "title.desc":
				scr_text_add(_settings_prefix + "目に疲れを感じた場合は、速やかにゲームを終了し、目を休めてください。");
			break;
			case "title.key":
				scr_text_add(_settings_prefix + "決定キー（" + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM)) + "）で進む");
			break;
		#endregion
		
		#region menu
			case "menu.start":
				scr_text_add(_menu_prefix + "始める <sprite spr_menu_icon 0>");
			break;
			case "menu.settings":
				scr_text_add(_menu_prefix + "設定 <sprite spr_menu_icon 1>");
			break;
			case "menu.quit":
				scr_text_add(_menu_prefix + "終了 <sprite spr_menu_icon 2>");
			break;
			
			case "settings.title":
				scr_text_add(_menu_prefix + "設定");
			break;
			
			case "settings.audio":
				scr_text_add(_menu_prefix + "サウンド設定");
			break;
				case "settings.master":
					scr_text_add(_menu_prefix + "主音量");
				break;
				case "settings.bgm":
					scr_text_add(_menu_prefix + "BGM");
				break;
				case "settings.env":
					scr_text_add(_menu_prefix + "環境音");
				break;
				case "settings.se":
					scr_text_add(_menu_prefix + "効果音");
				break;
			
			case "settings.controls":
				scr_text_add(_menu_prefix + "操作設定");
			break;
				case "settings.keyboard":
					scr_text_add(_menu_prefix + "キーボード");
				break;
					case "settings.key_up":
						scr_text_add(_menu_prefix + "上： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP)));
					break;
					case "settings.key_down":
						scr_text_add(_menu_prefix + "下： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN)));
					break;
					case "settings.key_right":
						scr_text_add(_menu_prefix + "右： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT)));
					break;
					case "settings.key_left":
						scr_text_add(_menu_prefix + "左： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT)));
					break;
					case "settings.key_confirm":
						scr_text_add(_menu_prefix + "決定： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM)));
					break;
					case "settings.key_cancel":
						scr_text_add(_menu_prefix + "キャンセル： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL)));
					break;
					case "settings.key_jump":
						scr_text_add(_menu_prefix + "ジャンプ： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP)));
					break;
					case "settings.key_grapple":
						scr_text_add(_menu_prefix + "グラップル： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE)));
					break;
				case "settings.controller":
					scr_text_add(_menu_prefix + "コントローラー");
				break;
				case "settings.controller_lost":
					scr_text_add(_menu_prefix + "<color red>接続されていません");
				break;
					case "settings.button_up":
						scr_text_add(_menu_prefix + "上： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP_GP)));
					break;
					case "settings.button_down":
						scr_text_add(_menu_prefix + "下： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN_GP)));
					break;
					case "settings.button_right":
						scr_text_add(_menu_prefix + "右： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT_GP)));
					break;
					case "settings.button_left":
						scr_text_add(_menu_prefix + "左： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT_GP)));
					break;
					case "settings.button_confirm":
						scr_text_add(_menu_prefix + "決定： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM_GP)));
					break;
					case "settings.button_cancel":
						scr_text_add(_menu_prefix + "キャンセル： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL_GP)));
					break;
					case "settings.button_jump":
						scr_text_add(_menu_prefix + "ジャンプ： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP_GP)));
					break;
					case "settings.button_grapple":
						scr_text_add(_menu_prefix + "グラップル： " + button_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE_GP)));
					break;
				case "settings.default":
					scr_text_add(_menu_prefix + "デフォルト設定");
				break;
			
			case "settings.lang":
				scr_text_add(_menu_prefix + "言語");
			break;
				case "settings.jp":
					scr_text_add(_menu_prefix + "日本語");
				break;
				case "settings.en":
					scr_text_add(_menu_prefix + "English");
				break;

			case "settings.videos":
				scr_text_add(_menu_prefix + "ビデオ設定");
			break;
				case "settings.brightness":
					scr_text_add(_menu_prefix + "明るさ");
				break;
				case "settings.fullscreen":
					scr_text_add(_menu_prefix + "フルスクリーン");
				break;
				case "settings.vsync":
					scr_text_add(_menu_prefix + "Vsync");
				break;
				case "settings.shader":
					scr_text_add(_menu_prefix + "シェーダー");
				break;
			
			case "settings.back":
				scr_text_add(_menu_prefix + "戻る");
			break;
			case "settings.done":
				scr_text_add(_menu_prefix + "完了");
			break;
			case "settings.on":
				scr_text_add(_menu_prefix + "ON");
			break;
			case "settings.off":
				scr_text_add(_menu_prefix + "OFF");
			break;
		#endregion
		
		#region pause
			case "pause.title":
				scr_text_add(_settings_prefix + "ポーズ中");
			break;
			case "pause.continue":
				scr_text_add(_settings_prefix + "続ける");
			break;
			case "pause.settings":
				scr_text_add(_settings_prefix + "設定");
			break;
			case "pause.menu":
				scr_text_add(_settings_prefix + "メニューへ戻る");
			break;
			case "pause.quit":
				scr_text_add(_settings_prefix + "やめる");
			break;
		#endregion
		
		#region diary
			case "diary":
				scr_text_add(_diary_prefix + "<scale 2>日記");
			break;
			case "diary.result":
				scr_text_add(_diary_prefix + "リザルト");
			break;
			case "diary.death":
				scr_text_add(_diary_prefix + "ミス：" + string(flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.DEATH)));
			break;
			case "diary.collectable":
				scr_text_add(_diary_prefix + "宝石：" + string(flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.COLLECTABLE)));
			break;
			case "diary.time":
				var _time = flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.TIME)/60;
				var _minute = floor(_time/60);
				var _second = _time mod 60;
				scr_text_add(_diary_prefix + "クリアタイム：" + string(_minute) + ":" + (_second < 10 ? "0" : "") + string(_second));
			break;
			case "diary.score":
			scr_text_add(_diary_prefix + "");
				//scr_text_add(_diary_prefix + "スコア：" + string(flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.SCORE)));
			break;
			case "diary.back":
				scr_text_add(_diary_prefix + "ステージセレクトへ");
			break;
		#endregion
		
		#region sign
			case "sign.traffic_light":
				scr_text_add(_dialog_prefix + "信号が<color red>赤<color white><sprite spr_icon_traffic 1>ならレバー<sprite spr_icon_lever 0>をふれてください。&<pause 15><color green>緑<color white><sprite spr_icon_traffic 0>の場合はレバー<sprite spr_icon_lever 0>をふれないでください。");
			break;

		#endregion
	}
}