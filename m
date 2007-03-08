Message-ID: <26d2cb010703071627g3cbdcffbx77532d3ac234bb7c@mail.gmail.com>
Date: Thu, 8 Mar 2007 10:27:57 +1000
From: "leon zadorin" <leonleon77@gmail.com>
Subject: Re: find out iso channel(s) used by a given node/(device-in-the-node)
	via libraw1394
In-Reply-To: <200703050007.l2507ZM1030770@turbo.physics.adelaide.edu.au>
MIME-Version: 1.0
References: <mailman.123232.1172759211.16820.linux1394-devel@lists.sourceforge.net>
	<200703050007.l2507ZM1030770@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

On 3/5/07, Jonathan Woithe <jwoithe@localhost> wrote:

> can do is grab iso packets and infer from those which is which.  For
> example, each iso packet will include the source node ID so you could
> cross-reference this with the GUIDs obtained when scanning the nodes earlier
> to deduce which camera was which iso channel.

Cool - thanks for that!

> Having said that, I *think* that video cameras all tend to use channel 63
> for streaming their data.  Therefore, unless the cameras detect when others
> are present and then opt for a different iso channel in this case, you will
> be receiving all camera streams in one iso channel (63).  However, each iso

Ah, I see... in that case I presume that each of the cameras will
still contact the resource manager for bandwidth allocation (i.e. many
cameras transmitting their iso data on the same channel will need to
ensure that such channel has enough bandwidth for all)?



