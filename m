Message-ID: <4B3533AE.3080707@s5r6.in-berlin.de>
Date: Fri, 25 Dec 2009 22:50:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: add fw_csr_string() helper function
References: <1261652397.2931.1351604549@webmail.messagingengine.com>
	<4B3371BE.1010808@s5r6.in-berlin.de>
In-Reply-To: <4B3371BE.1010808@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> confronted with a model whose firmware does not provide a model name
> text leaf:  The ieee1394 backend will crash with a NULL pointer
> dereference, while the firewire-core backend (before and after your
> patch) will cause firedtv-dvb.c::fdtv_alloc() to treat the device as a
> DVB-S2 model.

Not quite; with the firewire-core backend, fdtv_alloc() would correctly
fall through to "unknown type" due to an
	strlen(fdtv_model_names[i]) <= name_len
check.
-- 
Stefan Richter
-=====-==--= ==-- ==--=
http://arcgraph.de/sr/



