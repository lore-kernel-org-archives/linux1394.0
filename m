Message-ID: <4AC6E8CE.3080103@s5r6.in-berlin.de>
Date: Sat, 03 Oct 2009 08:01:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev examples
References: <6F92DD3CA5C7EA81AF85A4E3@[10.0.0.199]>
In-Reply-To: <6F92DD3CA5C7EA81AF85A4E3@[10.0.0.199]>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>, =?ISO-8859-1?Q?Kristian_H=F8?= =?ISO-8859-1?Q?gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kenneth Porter wrote:
> --On Friday, August 21, 2009 12:34 AM +0200 Stefan Richter 
> <stefanr@s5r6.in-berlin.de> wrote:
[...]
>> For now, there is not a lot of published example application code out
>> there which uses this interface.  There is of course the code of the two
>> libraries...
>> http://libdc1394.git.sourceforge.net/git/gitweb.cgi?p=libdc1394/libdc1394;a=blob;f=libdc1394/dc1394/juju/control.c
>> http://dennedy.org/cgi-bin/gitweb.cgi?p=dennedy.org/libraw1394.git;a=blob;f=src/fw.c
>> ...but I don't know if this can serve as a good inspiration to
>> application developers.
>>
>> Here are some small examples:
>> http://cgit.freedesktop.org/~krh/juju/tree/test
>> Could be though that they don't run out-of-the-box because they are from
>> before the drivers and interface were merged into the mainline kernel.
> 
> All the links here except the last one are still working. Where can I find 
> the juju/tree/test suite? Is it still online somewhere?

Kristian, do you have a public copy of this tree elsewhere?  If not, I
happen to have a local copy of it (head at
d769bba55397481430212c44ab8d22e76ee0bb49 from 2007-01-24) which I could
publish somewhere for historic reference and for the test tools --- if
you don't mind.
-- 
Stefan Richter
-=====-==--= =-=- ---==
http://arcgraph.de/sr/



