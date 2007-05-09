Message-ID: <46425611.6040206@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 01:15:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 10/10] Provide module aliase for backwards compatibility.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
	<1178584426258-git-send-email-krh@redhat.com>
	<11785844273627-git-send-email-krh@redhat.com>
	<1178584427321-git-send-email-krh@redhat.com>
	<11785844281912-git-send-email-krh@redhat.com>
	<11785844292389-git-send-email-krh@redhat.com>
	<11785844291987-git-send-email-krh@redhat.com>
	<46422CF3.9070101@s5r6.in-berlin.de>
	<46423862.5060103@s5r6.in-berlin.de>
In-Reply-To: <46423862.5060103@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Olaf Hering <olh@suse.de>

I wrote:
> I wrote:
>> As a test, I modified Gentoo's mkinitrd
> ...
>> findmodule sbp2 fails with
>> No module ieee1394 found for kernel 2.6.21.1, aborting.
>> findmodule ohci1394 fails with
>> No module ohci1394 found for kernel 2.6.21.1, aborting.
> ...
>> Adding an ieee1394 alias to fw-core does not help.
>> (Maybe that mkinitrd is buggy.)
> 
> "findmodule" sbp2 calls a hardcoded "findmodule ieee1394" and "findmodule
> ohci1394".
> 
> Perhaps this mkinitrd doesn't honor aliases.

Indeed, Gentoo's mkinitrd doesn't care for aliases.

> However, "modprobe sbp2" doesn't work for me either...

This was false alarm.  modprobe works perfectly with these aliases.
I only had some blacklist entries left in modprobe.conf at the first
attempt.  Sorry.  #-|
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



