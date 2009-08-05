Message-ID: <4A79D47B.1030004@s5r6.in-berlin.de>
Date: Wed, 05 Aug 2009 20:50:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <83591341.3872491249462521871.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <83591341.3872491249462521871.JavaMail.root@zimbra1-e1.priv.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Olivier Cloirec wrote:
> So the "no ack" to read-requests belongs to PCILynx requests if I well understand. 

Ah, indeed, the source and destination IDs look like the requests which 
end without ACK were sent from Windows to the Nosy node, while all the 
requests from Windows to the audio device were logged with ack_pending, 
though without Nosy seeing any responses from audio device to Windows.

The "missing ACK" behaviour is actually documented in the TSB12LV21BPGF 
Functional Description (scpa020a), bottom of page 59.

This behaviour of PCILynx in snooping mode should be harmless; however a 
_seriously_ buggy device could be irritated by that, I presume.
-- 
Stefan Richter
-=====-==--= =--- --=-=
http://arcgraph.de/sr/



