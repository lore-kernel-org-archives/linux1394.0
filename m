Subject: libiec61883 amdtp
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1100757159.27153.16.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 17 21:55:12 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Well, I just put finishing touches on libraw1394 - just updated iso
examples to new API - will release in a few days. 

Now, I was reviewing libiec61883, and amdtp is using the old raw1394 iso
API for reception, and I am deprecating it. So, I started to look into
converting it, but there are a few modes in the new API. One is a
special multi-iso-channel reception on a single handle and uses
bufferfill mode. However, due to a channel field in the amdtp handle, it
looks like the iec API is not well suited to this. Is it not common to
have multiple audio streams running? 

Outside of multichannel, we can use packet-per-buffer or bufferfill.
Whether multichannel or not, bufferfill mode in rawiso is limited to max
packet size of 2048. With amdtp, will there be a packet size over 2048?
Regardless of special multichannel reception above, it is still possible
to receive multiple channels using multiple handles in the app. Probably
for audio data, bufferfill makes sense because speed is regulated by
packet size and not by interleaving empty packets, right?





