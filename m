Date: Sat, 29 Aug 2009 12:00:19 -0700
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: Accessing config ROM
Message-ID: <47B40DDA0BF5790B8217544B@[10.170.7.6]>
In-Reply-To: <4A98E843.8000601@s5r6.in-berlin.de>
References: <84F4D069F5EAC7185D6D45D2@[10.170.7.6]>
	<4A98E843.8000601@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--On Saturday, August 29, 2009 11:35 AM +0200 Stefan Richter 
<stefanr@s5r6.in-berlin.de> wrote:

> More general would be to parse the config ROM and look for a Model_ID
> entry.  Model_ID entries can be present in the root directory of the
> config ROM, in a unit directory, and/or in an instance directory.  The
> fixed offset from the Windows code is only reliable if all device
> firmware versions, past and future, happen to place the entry right at
> this offset.

Ah, I'd forgotten that the ROM was organized as a hierarchy of pages. I 
need to go dig back through the spec and reread that part.

Is there a utility that can parse/validate/display the structure?

The device has fairly fixed firmware, so the offset has been "good enough" 
for now.

> Are you working in kernelspace or userspace?

Unknown, yet. I'm just about to embark on this, and noticed this while 
#if-ing out Windows code and putting in some stubs where the Linux code 
will go. Thanks for the pointers.







