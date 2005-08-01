Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <47f50d69a0498ebdb3873983ef7c6cc2@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: topology map
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  1 12:57:37 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

One of the things that the recent topology tool I posted does not 
support is cards with more than 4 ports. In particular, while it would 
detect the presence of a "more" SelfID packet in the topology, it just 
skips over it. I thought I'd fix this shortcoming. To my surprise 
though, when I plug in a card with 4 ports on it, I find that there is 
no "more" SelfID packet in there. I know the Linux drivers don't 
implement the protocol that is responsible for the topology, but they 
keep track of the topology nevertheless. Is it possible that it's not 
currently capable of putting the "more" SelfID packets in its topology 
info? Trying to figure out why it's not there otherwise.

TIA

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




