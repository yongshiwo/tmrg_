`ifndef _TOOLBOX_PRIORITY_MAILBOX_SV
`define _TOOLBOX_PRIORITY_MAILBOX_SV

class priority_mailbox #(type T = int);
	local T q[$];
	local semaphore mtx;
	
	function new();
		q.delete();
		mtx = new(1);
	endfunction
	
	function bit try_put(T e);
		if (mtx.try_get()) begin
			q.push_back(e);
			mtx.put();
			return 1;
		end
		return 0;
	endfunction
	
	task put(T e);
		mtx.get();
		q.push_back(e);
		mtx.put();
	endtask
	
	function bit try_get(ref T e);
		if (mtx.try_get()) begin
			e = q.pop_front();
			mtx.put();
			return 1;
		end
		return 0;
	endfunction
	
	task get(ref T e);
		mtx.get();
		if (q.size() == 0)
			e = null;
		else
			e = q.pop_front();
		mtx.put();
	endtask
	
	function bit try_peek(ref T e);
		if (mtx.try_get()) begin
			if (q.size() == 0)
				e = null;
			else
				e = q[0];
			mtx.put();
			return 1;
		end
		return 0;
	endfunction
	
	task peek(ref T e);
		mtx.get();
		if (q.size() == 0)
			e = null;
		else
			e = q[0];
		mtx.put();
	endtask
	
	function bit try_sort_and_peek(ref T e);
		if (mtx.try_get()) begin
			if (q.size() == 0)
				e = null;
			else begin
				q.rsort() with ( item.get_priority() );
				e = q[0];
				mtx.put();
			end
			return 1;
		end
		return 0;
	endfunction
	
	task sort_and_peek(ref T e);
		mtx.get();
		if (q.size() == 0)
			e = null;
		else begin
			q.rsort() with (item.get_priority());
			e = q[0];
		end
		mtx.put();
	endtask
	
	function bit try_sort_and_get(ref T e);
		if (mtx.try_get()) begin
			if (q.size() == 0)
				e = null;
			else begin
				q.rsort() with (item.get_priority());
				e = q.pop_front();
			end
			mtx.put();
			return 1;
		end
		return 0;
	endfunction
	
	task sort_and_get(ref T e);
		mtx.get();
		if (q.size() == 0)
			e = null;
		else begin
			q.rsort() with (item.get_priority());
			e = q.pop_front();
		end
		mtx.put();
	endtask
	
	task size(ref int unsigned res);
		mtx.get();
		res = q.size();
		mtx.put();
	endtask
	
	task delete(int idx = -1);
		mtx.get();
		if (idx < 0)
			q.delete();
		else
			q.delete(idx);
		mtx.put();
	endtask
	
	function bit try_delete(int idx = -1);
		if (mtx.try_get()) begin
			if (idx < 0)
				q.delete();
			else
				q.delete(idx);
			mtx.put();
			return 1;
		end
		return 0;
	endfunction
	
	task wait_not_empty();
		if (q.size() == 0) begin
			wait(q.size() != 0);
		end
	endtask
	
	task copy(ref T lhs[$]);
		mtx.get();
		foreach (q[e])
			lhs.push_back(q[e]);
		mtx.put();
	endtask
	
	task sprint(output string p);
		mtx.get();
		p = $sformatf("Priority MB contents (%0d commands):\n| Priority \t| Command\n", q.size());
		foreach (q[e]) begin
			p = {p, $sformatf("| %0d \t| %s\n", q[e].get_priority(), q[e].command.name())};
		end
		mtx.put();
	endtask
endclass

`endif //_TOOLBOX_PRIORITY_MAILBOX_SV
