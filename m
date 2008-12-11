Message-ID: <494113C3.4010208@s5r6.in-berlin.de>
Date: Thu, 11 Dec 2008 14:21:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iterating the FFADO iso handlers on Juju
References: <20081210223752.GU2348@ltw.loris.tv>	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
	<20081211113046.GV2348@ltw.loris.tv>
In-Reply-To: <20081211113046.GV2348@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, ffado-devel@lists.sf.net

Adrian Knoth wrote:
> adi@chopin:~$ grep "^open" juju-strace | grep 24
> open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24
> open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24

This is either scan_devices()'s and fw_set_port()'s dir or
fw_new_handle's inotify_fd.
-- 
Stefan Richter
-=====-==--- ==-- -=-==
http://arcgraph.de/sr/



