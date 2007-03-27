Message-ID: <4609782F.4040604@s5r6.in-berlin.de>
Date: Tue, 27 Mar 2007 22:01:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
References: <11749505221030-git-send-email-krh@redhat.com>	
	<1174985898.5023.23.camel@lov.localdomain>	
	<59ad55d30703270736k66d31bf7tc4385ad9dd9d511d@mail.gmail.com>	
	<1175007813.5023.76.camel@lov.localdomain>
	<59ad55d30703270928l2cd9a0b5ib09ea94b95e7741d@mail.gmail.com>
In-Reply-To: <59ad55d30703270928l2cd9a0b5ib09ea94b95e7741d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Kay Sievers <kay.sievers@vrfy.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
>> On Tue, 2007-03-27 at 09:36 -0500, Kristian Høgsberg wrote:
>>
>> > Here's what I'm using in the firewire subsystem.  I call the .show
>> > attribute before adding the attribute and only if it returns >= 0 do I
>> > add the attribute.
...
>> This creates the attributes after the device-registration, right? So
>> userspace will not see these attributes at event time, unless it spins
>> until they _may_ show up?
> 
> Yes, I can't see any other way to do it.  If I add them between
> device_initialize() and device_add() I crash.  I could dynamically
> create and set device->groups based on what key are available from the
> device in question.  I guess that could work well enough.

What if you always add all attributes?  If the device doesn't implement
an optional attribute, userspace gets to see \0 or \n\0 or whatever in
there.
-- 
Stefan Richter
-=====-=-=== --== ==-==
http://arcgraph.de/sr/



