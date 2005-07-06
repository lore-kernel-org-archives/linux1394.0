Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1120678061.29518.17.camel@kino.dennedy.org>
References: <14669C437B5AFC80D319380C@[10.0.0.14]> <42CC1E97.4030208@s5r6.in-berlin.de> <1120678061.29518.17.camel@kino.dennedy.org>
Message-Id: <1128e95b4458322877272a9d29ff9f9e@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: What is the right thing to do on a reset?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 12:46:40 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I have followed to general patterns in reset handlers for recv and xmit 
isoch streams. One is to simply do the update_generation() thing. The 
other is to do that as well as set a flag upon which next time around 
my loop which calls loop_iterate, will cause the handle to be 
stopped/shutdown and then init/start'ed. What is the "proper" way to 
handle resets?

--
Travis Griggs
Objologist
"There are a thousand hacking at the branches of evil to one who is 
striking at the root"-- Henry David Thoreau


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




