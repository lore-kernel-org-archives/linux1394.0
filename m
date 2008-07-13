Message-ID: <4879DCAA.3080707@joow.be>
Date: Sun, 13 Jul 2008 12:44:58 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>
In-Reply-To: <1215920480.17963.35.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Hi folks,
> 
> I'd like to write a patch to juju so userspace get can a copy of the
> timestamp quadlet from each isochronous packet header.
> 
> To refresh your memory, struct fw_cdev_create_iso_context has a field
> "header_size" which contains the number of bytes of header to store for
> each iso packet.  If header_size (call it N) is 0, no header is saved.
> If N=4, the header for each iso packet is saved.  If N > 4, then N-4
> bytes are taken from each payload and stored with the header.  I don't
> know of any application that actually uses that third option (please
> tell me if there is one).

It depends on what you define as "ISO header". What FFADO (and any other 
IEC61883 application AFAIK) use is: the first two quadlets of an ISO 
packet (len/tag/channel/tcode/sy and header_CRC), and then the next two 
quadlets as the IEC61883 header.

I guess that the first two quadlets are automatically provided by the 
1394 stack, since AFAIK they are processed and stripped from the payload 
by the OHCI hardware.

The next two quadlets we need form the "Two-quadlet CIP header", 
containing things like the data block size, data block count and SYT 
timestamp.

> 
> I'd like to change this semantics as follows:
> 
> If N = 0, no header is saved.
> If N = 4, the iso header is saved.
> If N = 8, the iso timestamp is saved in addition to the header.
> If N > 8, then N-8 bytes are taken from the payload and stored with the
> header.

 From this I understand that the ISO header you mean is the first 
quadlet of the IEC-61883 CIP. I would think that the only sensible use 
of header-stripping is to strip both the 'header' AND the timestamp.

For audio/midi applications doing so would result in a continuous buffer 
that has the interleaved format as supported by most audio API's.

So to summarize: what we'll be using is the mode where the CIP header 
would be stripped from the packets into a separate buffer.

> 
> The good news about this change is there are no API differences.
> 
> Now, as long as no existing application uses the N>4 case, there is no
> backwards compatibility problem.  However, new applications that would
> use the N>4 case would need to detect whether this feature exists in the
> kernel or not.
How may applications already use the new stack? Especially ISO 
applications? Does the new stack already support sending on multiple 
channels?

Greets,

Pieter



