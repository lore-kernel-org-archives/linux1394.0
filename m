Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <6d00810f8ee44a616bd7c05c36056bb8@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Topology Tool
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 27 09:50:33 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I've thrown together a little command line tool, which prints out a 
tabbed printing of the bus topology. It's handy. One piece of 
information, I'd like to add, is which node is the one you're running 
the little program from. Is there a way to determine that? I have a 
hunch that it might be something to do with raw1394_get_local_id(). A 
simple printf of that value, revealed that if its in there, it's buried 
with some other bits. Looking for a confirmation that yup, that's the 
right place to look, or a hint in a better direction.

TIA

I am curious what information from the SelfID packets could be printed 
to make this a useful tool to others? For example, I like to print the 
power class for each entry, so I can tell which nodes are Linux server 
CPUs vs embedded devices.

--
Travis Griggs
Objologist
"Conference calls: the appearance of doing work without the substance 
thereof" -- Bruce Boyer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




