Subject: Followup Re: GASP-666 results (Re: PATCH: gasp-666)
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <1037363299.1347.7.camel@paragon.slim>
References: <1037324300.2506.3470.camel@stevek>
	 <1037363299.1347.7.camel@paragon.slim>
Message-Id: <1037368924.3114.3.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 06:02:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi,

A followup on my previous results. I tried to use my iBot DC camera with
version 666 of the Linux IEEE1394 drivers patched with your GASP patch to no avail.
I didn't use the camera for a long while so it could be broken. But reverting
back to plain 2.4.19 drivers makes it work again. So there's something wrong
with the ISO stuff. Next step is to try plain 666 drivers to rule out if your
patch broke ISO.

Cheers,

Jurgen





