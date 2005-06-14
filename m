Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <dc2f1e9165b5c36fba3583d2aa70c0ca@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: epoll() example for isoch recv
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 14 16:49:55 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Does anyone have such an example? I have some iso receive code that I 
need to modify, and I thought I'd give epoll a try. I've had some weird 
behavior with poll and the 1394 fd's before, which leads to wonder if 
I'm missing some nuance. So... if you hade to epoll on a 1394 fd, how 
would you do it? If you have an example using just normal poll() or 
select(), that actually might be enlightening as well.

TIA

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




