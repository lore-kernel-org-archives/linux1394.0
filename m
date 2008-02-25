Message-ID: <47C311DE.8090802@s5r6.in-berlin.de>
Date: Mon, 25 Feb 2008 20:07:10 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.25-rc2: ohci1394 problem
References: <47BBDB07.80409@m3y3r.de> <47BBF771.40203@s5r6.in-berlin.de>
	<47BC6918.4000203@m3y3r.de> <47BC6E42.10409@s5r6.in-berlin.de>
	<47BC6EEC.4020000@s5r6.in-berlin.de> <47C04F99.6030704@m3y3r.de>
	<47C05A51.7000209@s5r6.in-berlin.de> <47C3079E.9080309@m3y3r.de>
	<47C30FBE.6020903@s5r6.in-berlin.de>
In-Reply-To: <47C30FBE.6020903@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Meyer <thomas@m3y3r.de>
Cc: linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

> Thomas Meyer wrote:
>> So i did a "make clean" and a "make" (not a make -j3 as i use to do) 
>> and recompiled 2.6.25-rc3 and now it works again. Case closed under 
>> strange error.
>> 2.6.24 works with the same config, i.e. both drivers are build as 
>> modules.

BTW, of course "make -j..." is supposed to work.  I use it all the time 
and also did runtime tests of -rc2 and -rc3 built in that way, FWIW.
-- 
Stefan Richter
-=====-==--- --=- ==--=
http://arcgraph.de/sr/



