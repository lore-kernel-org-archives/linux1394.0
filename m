Subject: Re: ARM get_buf ?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <18646.1070434892@www58.gmx.net>
References: <14614087226.20031203000112@php-site.de>
	 <18646.1070434892@www58.gmx.net>
Message-Id: <1070513402.2635.76.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  3 20:51:00 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-12-03 at 02:01, Alexander Neundorf wrote:
> > Hello Everybody, 
> >  
> >       I  am  trying  to  understand  the  the great ARM functionality. 
> ... 
> >       function  description  it  copies  the  memory,  but there is no 
> >       reason  to  do so. Isn't it? A direct mapping would be much more 
> >       efficient.  Actually,  I  am  not  sure  which one is used. Does 
> >       anybody knows this for sure? 
>  
> It copies. 
> Feel free to send patches if you feel this is not good enough :-) 

was not a mmap-based implementation considered tricky because the
raw1394_iso api is using mmap?

I thought there was an mmap-based implementation of ARM that floated
around that was incompatible with the iso functions. No one figured out
a way to make the two work together (don't ask me!).

There are two main driving factors for iso getting the mmap priority.
One is that it used it first :-). The other is that iso streaming is a
much more common firewire application than providing async access to
large memory spaces.

I am curious, for ARM, would it be possible to map userspace buffers
using kiobuf and avoid some tangling with iso's use of mmap?





