From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20040128095808.GA8625@localhost>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <6474.1075290779@www57.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 13:25:07 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hello,  
>  
> I am curious whether there are plans to add bandwidth allocation code to 
> the raw1394 module.  
 
I think there were arguments against supporting the bandwidth allocation. I
think 
the reason was that different devices behave in different ways, so that it
usually 
works better without allocating. 
 
> I have already included bandwidth allocation code to my userspace code but

 
Can you please post this code ? I'm interested in it. I'd also like to have
some 
kind of bandwidth allocation. 
For me some simple functions like get_free_bandwidth(), allocate_bandwidth()

and release_bandwidth() would be good enough. Then the user space 
applications can chose whether they want to ignore it or not. 
 
> there are reasons why it should go into the module:      
>  
> If the application crashes, there is no reliable way to free the resources

> the app has previously  allocated. If you then restart the application, it
will  
 
How about signal handlers ? 
 
Bye 
Alex 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Bis 31.1.: TopMail + Digicam für nur 29 EUR http://www.gmx.net/topmail




