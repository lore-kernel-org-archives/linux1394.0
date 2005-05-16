From: Bill Fink <billfink@mindspring.com>
Subject: Re: [Freebob-devel] libavc1394 endianness bug
Message-Id: <20050517011319.2814a318.billfink@mindspring.com>
In-Reply-To: <4288C5D9.5070309@joow.be>
References: <4288B198.7050308@esat.kuleuven.ac.be>
	<200505161712.38150.wagi@monom.org>
	<200505161715.23194.wagi@monom.org>
	<4288C5D9.5070309@joow.be>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 22:14:23 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: wagi@monom.org, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net, ppalmers@esat.kuleuven.ac.be, dan@dennedy.org

On Mon, 16 May 2005, Pieter Palmers wrote:

> That would be due to this code:
>             g_fcp_response_length=length/sizeof(quadlet_t);
>             /* check if floor'ed*/
>             if(g_fcp_response_length*sizeof(quadlet_t)<length) {
>                 g_fcp_response_length+1;
>             }

I don't know anything about this code, but shouldn't that be:

                g_fcp_response_length+=1;

above?  Or was that just a typo?

						-Bill



> I did this to support the scenario where the length isn't an integer nb 
> of quadlet_t's.
> I don't know if this is allowed by the spec, but this was just to be safe.
> 
> As I'm thinking about it: it has to be an integer nb of quadlet_t's in 
> order to allow byte swapping.



