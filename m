Message-ID: <47F32E44.6060102@s5r6.in-berlin.de>
Date: Wed, 02 Apr 2008 08:57:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <200804012248.m31Mmoef021991@turbo.physics.adelaide.edu.au>
In-Reply-To: <200804012248.m31Mmoef021991@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, wagi@monom.org, pieterp@joow.be

Jonathan Woithe wrote:
> I'll see if I can run a few quick
> tests tonight to discover the impact of missing iso packets.

Linus released 2.6.25-rc8 yesterday, I expect 2.6.25 to follow soon. 
Linus will then open his usual 2 weeks long feature merge window for 
2.6.26. That is, I and Pieter still have some time to do adjustments 
(e.g. make it a feature into which the libraw1394 client has to opt in) 
if you turn up issues with this change in iso transmit policy.
-- 
Stefan Richter
-=====-==--- -=-- ---=-
http://arcgraph.de/sr/



