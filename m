Mime-Version: 1.0 (Apple Message framework v746.2)
Message-Id: <CBB7C396-F7A4-4E9E-B29D-037CAB4A7AD4@key.net>
From: Travis Griggs <TGriggs@key.net>
Subject: raw1394_iso_recv_flush()
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 14 13:42:10 2006
Content-Type: text/plain;
	format="flowed";
	charset="US-ASCII";
	delsp="yes"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Couple of questions:

1) Has anyone used epoll with a 1394 fd?
2) When is the correct time to call raw1394_iso_recv_flush()? Before  
or after a poll/select/epoll?
3) Has anyone actually ever used this call? I put it and some other  
changes and got a kernel panic. I'm backing up now to try one thing  
at a time and see which particular change caused the panic.

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.



-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




