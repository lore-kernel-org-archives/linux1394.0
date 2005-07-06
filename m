Subject: Re: Isoch data length in header
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <14669C437B5AFC80D319380C@[10.0.0.14]>
References: <14669C437B5AFC80D319380C@[10.0.0.14]>
Message-Id: <1120674647.29518.5.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 11:33:28 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2005-07-06 at 09:51 -0700, Kenneth Porter wrote:
> Does the length in the isoch header include the header and 2 CRC quadlets? 
> I've been assuming it doesn't and only includes the payload. (I'm trying to 
> interpret packet dumps and it's not clear where the packet ends.)

The packet itself has a header 2 CRC quadlets, but if you are receiving
it through OHCI, it is delivered to your buffer space in 4 different
ways: see 10.6 in the OHCI spec.
How are you dumping packets--in the kernel or through one of the APIs?
If API, which one?






