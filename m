From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 1394 Transaction labels 
Message-ID: <NDBBLGIKBJENLAMOLFHGIEENAEAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <3DF77E7E.8000009@smarttech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 10:28:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Lovece <benjaminl@smarttech.com>, linux1394-devel@lists.sourceforge.net

Benjamin,
   The 1394 specs define a nexus that allows devices to remain contact
through the split transaction. That nexus is (Source ID, Destination ID,
tLabel). Within this paradigm tLabel _numbers_ may in fact be repeated,
since it's really the three items together that matter.

   I am not following your statement that it should be something that is
assigned at the bus level. Could you go a bit deeper?

Thanks,
Mark

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
Benjamin Lovece
Sent: Wednesday, December 11, 2002 10:06 AM
To: linux1394-devel@lists.sourceforge.net
Subject: 1394 Transaction labels


Hi, I've been doing some work with Linux, and trying to get it to talk
to our cameras properly.  I encountered a problem with the transaction
labels before, in the early driver versions, and it seems some work has
been done to fix it.  However, I'm not sure as to why whoever wrote the
code, chose to setup tlabels for each node, when it's actually tlabels
per bus.  So right now, under the hpsb_get_tlabel, to get a tlabel, they
index into the tpool structure array.  This however, should be a single
item, not an array, or have it be an item per bus, not per node, as it
is now.  Otherwise, the tlabels seem to work at the beginning, but then
they deteriorate into pretty bizarre situations. I've tried the solution
out myself, and seen it on our 1394 bus analyzer, and it works.  If
whoever's responsible for the code has any questions about what I'm
saying, feel free to send me an email.
benjamin



-------------------------------------------------------
This sf.net email is sponsored by:
With Great Power, Comes Great Responsibility
Learn to use your power at OSDN's High Performance Computing Channel
http://hpc.devchannel.org/
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





