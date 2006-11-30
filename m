Message-ID: <456F6CDD.4000908@s5r6.in-berlin.de>
Date: Fri, 01 Dec 2006 00:44:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: IEEE1394 error on 2.6.19-rt1 kernel
References: <1164920083.3923.83.camel@zordi>
In-Reply-To: <1164920083.3923.83.camel@zordi>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: joel silvestre <j.silvestre@wanadoo.fr>
Cc: linux1394-devel@lists.sourceforge.net

joel silvestre wrote:
...
> ieee1394: Error parsing configrom for node 0-00:1023

May happen, is certainly not an error.

> ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> doh, someone wants to mess with state set

No problem. Looks like the remote node wanted to change a value of a
local register, but this shouldn't be required for a remote audio device
to function.

> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[000f1b1000000042]

This indicates that the above error was recovered from.

> ieee1394: raw1394: /dev/raw1394 device initialized
> audit(1164919351.920:3): avc:  denied  { getattr } for  pid=3078
> comm="pam_console_app" name="raw1394" dev=tmpfs ino=12699
> scontext=system_u:system_r:pam_console_t:s0-s0:c0.c1023
> tcontext=system_u:object_r:device_t:s0 tclass=chr_file
...

Seems your program has insufficient permission to access /dev/raw1394.
This is configured differently from distribution to distribution.
-- 
Stefan Richter
-=====-=-==- ==-- ----=
http://arcgraph.de/sr/



