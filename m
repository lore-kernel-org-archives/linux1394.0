From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Oracle SBP2 endpoint code
Message-ID: <20031022223046.GB1569@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <87he24eldg.fsf@enki.rimspace.net> <20031020024836.GI866@phunnypharm.org> <878yngehih.fsf@enki.rimspace.net> <20031020074805.GA28658@aldebaran.wimmekes.net> <20031020230245.GB16911@ca-server1.us.oracle.com> <87k76xk5af.fsf@enki.rimspace.net>
Mime-Version: 1.0
In-Reply-To: <87k76xk5af.fsf@enki.rimspace.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 16:00:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Pittman <daniel@rimspace.net>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Oct 22, 2003 at 07:09:12PM +1000, Daniel Pittman wrote:
> 3. Nothing like a roadmap for the code. 
> 
> This makes it a bit hard to understand the system on first glance,
> though the code is nicely clean and modular.
> 
> It looks like most of the work is in the librbc library, with a few
> changes outside it if the API has to change for the larger values.
> 
> Is this roughly correct?

libjconfig - Simple config file parsing code
librbc - Provides a disk abstraction, and an interface to process SCSI
         commands on it
libsbp2 - SBP-2 protocol code. Provides the manager and worker state
          machines
src - The glue to put it all together

-Manish



