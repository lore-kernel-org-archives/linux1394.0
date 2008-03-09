Date: Sun, 9 Mar 2008 23:19:44 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080309221944.GA3863@netgate.macqel>
References: <20080309220225.GA3411@netgate.macqel>
	<47D460BB.8050705@php-site.de>
MIME-Version: 1.0
In-Reply-To: <47D460BB.8050705@php-site.de>
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias =?iso-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Matthias,

On Sun, Mar 09, 2008 at 11:12:11PM +0100, Matthias Hänel wrote:
> Dear Philippe,
>
>
> Philippe De Muyter schrieb:
>> Hi ieee1394 linux experts,
>>
>> I tried once again to use an optic fiber ieee1394b repeater to connect an
>> ieee1394a iidc camera to linux using now opensuse 10.3 
>> (2.6.22.17-0.1-bigsmp).
>>
>> That does not work :( i.e. linux does not even detect there is a camera
>> connected, and once I got in that situation, even with a direct ieee1394a
>> cable the camera is not detected anymore. coriander e.g. is blocked
>> endlessly in startup.
>>
>> Of course, after a reboot, my iidc camera works flawlessly with a direct
>> ieee1394a cable.
>>
>> Do you know if that repeater support problem is fixed in the current
>> sources or with the alternative stack or if some specific optic fiber
>> repeater happen to work ?
>>
>> Thanks in advance.
>>
>> PS : tomorrow I'll be able to provide the kernel messages if someone
>> is interested.
>>
>>   
> This actually works pretty good as far as I know.

Here I work with a 1394a card and camera, but with a 1394b repeater.
Is your setup similar ?

> You probably need to adapt the arbitration gap count.
> It's actually not implemented by libdc or libraw... You will have to write 
> by raw1394_write some value
> acording to the IEEE standard.

When and where ? :)

My test setup is actually very simple :

1) I start my computer with nothing connected, then I connect the repeater
to the computer and the camera to the other repeater
or
1) I start my computer with the repeaters and camera already connected.

2) I start the coriander program

Result : the coriander window does not appear, nothing else appears,  and the
coriander command is not killable.

When and where should I write that special value ?

Philippe



