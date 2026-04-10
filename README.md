# TMRG toolset

The TMRG toolset assists in the process of creating digital designs immune to single event upsets. The immunity is provided by means of triple modular redundancy.

## Documentation

Documentation is avaliable at https://cern.ch/tmrg ([PDF](https://cern.ch/tmrg/tmrg.pdf) , [HTML](https://cern.ch/tmrg/)).

## Installation

Information about how to install the TMRG toolset are avaliable at https://tmrg.web.cern.ch/tmrg/getting_started.html.

## Frequently Asked Questions (FAQ)

Frequently Asked Questions can be found at https://tmrg.web.cern.ch/tmrg/faq.html.

## Build status

Master branch build status: [![build status](https://gitlab.cern.ch/tmrg/tmrg/badges/master/build.svg)](https://gitlab.cern.ch/tmrg/tmrg/commits/master) [![coverage report](https://gitlab.cern.ch/tmrg/tmrg/badges/master/coverage.svg)](https://gitlab.cern.ch/tmrg/tmrg/commits/master) 

## Citations

In papers and reports, please refer to TMRG as follows: 

```
@article{TMRG,
  author={S. Kulis},
  title={Single Event Effects mitigation with TMRG tool},
  journal={Journal of Instrumentation},
  volume={12},
  number={01},
  pages={C01082},
  url={http://stacks.iop.org/1748-0221/12/i=01/a=C01082},
  year={2017},
  abstract={Single Event Effects (SEE) are a major concern for integrated
    circuits exposed to radiation. There have been several techniques
    proposed to protect circuits against radiation-induced upsets. Among the
    others, the Triple Modular Redundancy (TMR) technique is one of the most
    popular. The purpose of the Triple Modular Redundancy Generator (TMRG)
    tool is to automatize the process of triplicating digital circuits
    freeing the designer from introducing the TMR code manually at the
    implementation stage. It helps to ensure that triplicated logic is
    maintained through the design process. Finally, the tool streamlines the
    process of introducing SEE in gate level simulations for final
    verification.}
}
```

## Licenses

This software is distributed under the terms of the GPL Version 2 license. A copy of this license can be found in [LICENSE.md](LICENSE.md).

## Contributors

  * Szymon Kulis, EP/ESE/ME CERN (@skulis)
  * Stefan Biereigel, EP/ESE/ME CERN (@sbiereig)
  * Matteo Lupi, EP/ESE/ME CERN (@mlupi)
  * Andrea Paterno', EP/ESE/ME CERN (@apaterno)
  * Adrian Fiergolski, EP/ESE/ME CERN (@afiergol)

## Contributing

All types of contributions, being it minor and major, are very welcome.

# Testing
Testing is achieved via a CI

1. Internal testcases (via pytest)
2. External testcases (via [sv-tests](https://github.com/chipsalliance/sv-tests))
3. Test on selected projects using tmrg

The last step is required to make sure tmrg can be used in these active projects.

## Overview of test on selected projects
This document describes the GitLab CI setup that allows controlled, pre-merge testing of **TMRG** (used as a submodule) against its dependent repositories **Picopix**, **FastRICH**, and **Mosaix**.

The flow is triggered manually by a designated user (@mlupi/@apulli) from within an MR in TMRG.
Downstream pipelines in the other repositories, run with @mlupi/@apulli identity via the GitLab CI job token.
The MR cannot be merged until the downstream pipelines have all passed (or an emergency bypass is invoked by an Owner, @skulis).

---

### Normal Flow (Step by Step)
1. A developer opens an MR in this repo.
2. GitLab starts the MR pipeline.
The `trigger-*` jobs appear as **manual** (play button).
3. The pipeline status is **blocked** — the MR **merge button is disabled**.
4. Other Maintainers see the play buttons but they are greyed out (not in the `submodule-testing` allowed list).
5. MR is reviewed and approved by the relevant parties.
6. @mlupi or @apulli clicks ▶ on `trigger-*` jobs.
7. GitLab issues `CI_JOB_TOKEN` as `mlupi` and fires pipelines in the selected projects.
8. Each downstream pipeline checks out tmrg/tmrg at the MR SHA and runs its tests.
9. `strategy: depend` mirrors the downstream results back to tmrg/tmrg's pipeline.
10. **All pass** → pipeline turns **green** → merge button **enabled**.
    **Any fail** → pipeline turns **red** → merge button **remains disabled**.

---

### Emergency Bypass Flow
Use only when a fix is urgently needed and waiting for downstream CI is not acceptable.

> ⚠️ The bypass leaves a permanent, auditable trace in the pipeline log with the triggering username.

1. An **Owner** of tmrg/tmrg opens the MR pipeline view.
2. Clicks ▶ on the `emergency-bypass` job.
3. The job logs: `EMERGENCY BYPASS activated by <username> — downstream tests skipped`.
4. The pipeline turns **green** without running downstream CI.
5. The MR merge button becomes **enabled**.
6. The bypassing Owner should leave a comment on the MR explaining the reason.

---

## Implementation Details

### Protected Environments
Two protected environments are defined in tmrg/tmrg under **Settings → CI/CD → Protected Environments**:

| Environment name    | Allowed to deploy | Purpose                                    |
|---------------------|-------------------|--------------------------------------------|
| `submodule-testing` | @mlupi/@apulli    | Trigger downstream CI in selected projects |
| `emergency-bypass`  | Owners (@skulis)  | Skip downstream CI in emergencies          |

Other Maintainers in tmrg/tmrg cannot trigger jobs assigned to these environments.

### Access Requirements Summary

| Who               | tmrg/tmrg role | Can trigger selected project's CI | Can use bypass | Can merge MR             |
|-------------------|----------------|-----------------------------------|----------------|--------------------------|
| Owners            | Owner          | ❌ No (unless added)              | ✅ Yes         | Yes (via bypass)         |
| @mlupi/@apulli    | Developer+     | ✅ Yes                            | ❌ No          | If pipeline green        |
| Other Maintainers | Maintainer     | ❌ No                             | ❌ No          | If pipeline green        |
| Developers        | Developer      | ❌ No                             | ❌ No          | ❌ No (branch protected) |

### Job Token Identity
`CI_JOB_TOKEN` is issued with the identity of the **user who clicked the manual job button**.
Since only @mlupi/@apulli can click `trigger-*`, the downstream pipelines in selected projects always authenticate as @mlupi/@apulli.
No personal access tokens or impersonation are needed.
