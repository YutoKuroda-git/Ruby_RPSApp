
quit_game = false

loop do
puts "じゃんけん..."

is_draw = false
winner = nil

# じゃんけんループ
loop do
  puts "0(グー)1(チョキ)2(パー)3(戦わない)"
  player = gets.to_i

while player != 0 && player != 1 && player != 2 && player != 3
  puts "0~3の数字を入力してください"
  player = gets.to_i
end

if player == 3
  puts "---------------"
  puts "戦いません"
  puts "---------------"
  quit_game = true
  break
end

cpu = rand(3)

if is_draw
  puts "ショ！"
else
  puts "ホイ！"
end

puts "---------------"

case player
when 0
  puts "あなた:グーを出しました"
when 1
  puts "あなた:チョキを出しました"
when 2
  puts "あなた:パーを出しました"
end

case cpu
when 0
  puts "相手: グーを出しました"
when 1
  puts "相手: チョキを出しました"
when 2
  puts "相手: パーを出しました"
end

puts "---------------"

# あいこ
if player == cpu
  puts "あいこで..."
  is_draw = true
  next
end

# じゃんけん勝敗
if(player == 0 && cpu == 1) ||
  (player == 1 && cpu == 2) ||
  (player == 2 && cpu == 0)
  winner = :player
else
  winner = :cpu
end
break
end

break if quit_game

# あっち向いてホイ
puts "あっち向いて～"
puts "0(上)1(下)2(左)3(右)"
player_dir = gets.to_i

while player_dir != 0 && player_dir != 1 && player_dir != 2 && player_dir != 3
  puts "0~3の数字を入力してください"
  player_dir = gets.to_i
end

cpu_dir = rand(4)
puts "ホイ！"
puts "---------------"

case winner 
when :player
  case player_dir
  when 0 then puts "あなた:上"
  when 1 then puts "あなた:下"
  when 2 then puts "あなた:左"
  when 3 then puts "あなた：右"
  end

  case cpu_dir
  when 0 then puts "相手:上"
  when 1 then puts "相手:下"
  when 2 then puts "相手:左"
  when 3 then puts "相手：右"
  end

when :cpu
  case cpu_dir
  when 0 then puts "相手:上"
  when 1 then puts "相手:下"
  when 2 then puts "相手:左"
  when 3 then puts "相手：右"
  end

  case player_dir
  when 0 then puts "あなた:上"
  when 1 then puts "あなた:下"
  when 2 then puts "あなた:左"
  when 3 then puts "あなた：右"
  end
end

puts "---------------"

# あっち向いてホイ勝敗
if player_dir == cpu_dir
  if winner == :player
  puts "勝負あり！（あなたの勝ち）"
  else
  puts "勝負あり！（相手の勝ち）"
  end
  break
else
  puts "セーフ！"
  puts "---------------"
  next
end
end