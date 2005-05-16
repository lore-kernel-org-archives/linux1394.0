From: Daniel Wagner <wagi@monom.org>
Subject: Re: [Freebob-devel] libavc1394 endianness bug
References: <4288B198.7050308@esat.kuleuven.ac.be> <200505161712.38150.wagi@monom.org>
In-Reply-To: <200505161712.38150.wagi@monom.org>
MIME-Version: 1.0
Message-Id: <200505161715.23194.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 08:16:54 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: freebob-devel@lists.sourceforge.net, Pieter Palmers <ppalmers@esat.kuleuven.ac.be>, Dan Dennedy <dan@dennedy.org>

> stream_format test commando. I have tried your patch. As it seems you patch
> has a off by one problem:
>   ntohl_block(response, g_fcp_response_length + 1);
> instead of
>   ntohl_block(response, g_fcp_response_length);

of course the other way around...



