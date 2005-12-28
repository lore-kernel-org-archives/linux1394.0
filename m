Message-ID: <43B2B2EE.6050301@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Problems (bug?) when restarting ISO xmit/recv
References: <43B29EA9.6090904@esat.kuleuven.ac.be>
In-Reply-To: <43B29EA9.6090904@esat.kuleuven.ac.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 07:45:04 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <ppalmers@esat.kuleuven.ac.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I wrote:

> A more problematic problem is when running the modified howdysend.c: 
> after two restarts the program hangs. This time the start_on_cycle is 
> used, but there is a strange first packet.

the strange packet is due to using %u for a signed integer. the other 
questions remain.

Pieter



